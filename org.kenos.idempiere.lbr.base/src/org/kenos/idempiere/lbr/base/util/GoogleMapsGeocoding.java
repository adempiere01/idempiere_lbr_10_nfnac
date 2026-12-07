package org.kenos.idempiere.lbr.base.util;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.math.BigDecimal;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.logging.Level;

import org.compiere.model.MSysConfig;
import org.compiere.util.CLogger;
import org.json.JSONArray;
import org.json.JSONObject;
import org.kenos.idempiere.lbr.base.model.SysConfig;

public class GoogleMapsGeocoding {
    
    private static final CLogger log = CLogger.getCLogger(GoogleMapsGeocoding.class);
    private static final String GEOCODING_URL = "https://maps.googleapis.com/maps/api/geocode/json";
    
    public static class Coordinates {
        private final BigDecimal latitude;
        private final BigDecimal longitude;
        
        public Coordinates(BigDecimal latitude, BigDecimal longitude) {
            this.latitude = latitude;
            this.longitude = longitude;
        }
        
        public BigDecimal getLatitude() {
            return latitude;
        }
        
        public BigDecimal getLongitude() {
            return longitude;
        }
    }
    
    public static Coordinates getCoordinates(String address, int clientId) {
        String apiKey = MSysConfig.getValue(SysConfig.LBR_GMAPS_API_KEY, "", clientId);
        if (apiKey == null || apiKey.trim().isEmpty()) {
            log.warning("Google Maps API key not configured in SysConfig: " + SysConfig.LBR_GMAPS_API_KEY);
            return null;
        }
        
        if (address == null || address.trim().isEmpty()) {
            log.warning("Address is empty, cannot geocode");
            return null;
        }
        
        try {
            String encodedAddress = URLEncoder.encode(address.trim(), StandardCharsets.UTF_8.toString());
            String urlString = GEOCODING_URL + "?address=" + encodedAddress + "&key=" + apiKey;
            
            URL url = new URL(urlString);
            HttpURLConnection connection = (HttpURLConnection) url.openConnection();
            connection.setRequestMethod("GET");
            connection.setConnectTimeout(10000);
            connection.setReadTimeout(10000);
            
            int responseCode = connection.getResponseCode();
            if (responseCode != HttpURLConnection.HTTP_OK) {
                log.warning("Google Geocoding API returned error code: " + responseCode);
                return null;
            }
            
            StringBuilder response = new StringBuilder();
            try (BufferedReader reader = new BufferedReader(
                    new InputStreamReader(connection.getInputStream(), StandardCharsets.UTF_8))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    response.append(line);
                }
            }
            
            JSONObject jsonResponse = new JSONObject(response.toString());
            String status = jsonResponse.getString("status");
            
            if (!"OK".equals(status)) {
                log.warning("Google Geocoding API returned status: " + status);
                return null;
            }
            
            JSONArray results = jsonResponse.getJSONArray("results");
            if (results.length() == 0) {
                log.info("No geocoding results found for address: " + address);
                return null;
            }
            
            JSONObject firstResult = results.getJSONObject(0);
            JSONObject geometry = firstResult.getJSONObject("geometry");
            JSONObject location = geometry.getJSONObject("location");
            
            BigDecimal latitude = new BigDecimal(location.getDouble("lat"));
            BigDecimal longitude = new BigDecimal(location.getDouble("lng"));
            
            if (log.isLoggable(Level.INFO)) {
                log.info("Geocoded address '" + address + "' to coordinates: " + 
                        latitude + ", " + longitude);
            }
            
            return new Coordinates(latitude, longitude);
            
        } catch (Exception e) {
            log.log(Level.SEVERE, "Error geocoding address: " + address, e);
            return null;
        }
    }
}