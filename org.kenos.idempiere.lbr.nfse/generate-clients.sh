#!/bin/bash

# Navigate to the project directory
cd "$(dirname "$0")"

SPECS_DIR="src/main/resources/nacional-openapi"
OUTPUT_BASE="generated-client"

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_BASE"

echo "Starting API client generation..."
echo "================================"

# Function to generate client for a specific spec
generate_client() {
  local spec_file="$1"
  local spec_name=$(basename "$spec_file" .json)

  # Determine package structure based on file name
  case "$spec_name" in
    prod-adn-contribuinte)
      api_package="br.gov.nfse.adn.contribuinte.api"
      model_package="br.gov.nfse.adn.contribuinte.model"
      invoker_package="br.gov.nfse.adn.contribuinte.client"
      ;;
    prod-adn-municipio)
      api_package="br.gov.nfse.adn.municipio.api"
      model_package="br.gov.nfse.adn.municipio.model"
      invoker_package="br.gov.nfse.adn.municipio.client"
      ;;
    prod-adn-param-municipais)
      api_package="br.gov.nfse.adn.parametros.api"
      model_package="br.gov.nfse.adn.parametros.model"
      invoker_package="br.gov.nfse.adn.parametros.client"
      ;;
    prod-adn-recepcao)
      api_package="br.gov.nfse.adn.recepcao.api"
      model_package="br.gov.nfse.adn.recepcao.model"
      invoker_package="br.gov.nfse.adn.recepcao.client"
      ;;
    prod-cnc-consulta)
      api_package="br.gov.nfse.cnc.consulta.api"
      model_package="br.gov.nfse.cnc.consulta.model"
      invoker_package="br.gov.nfse.cnc.consulta.client"
      ;;
    prod-cnc-municipio)
      api_package="br.gov.nfse.cnc.municipio.api"
      model_package="br.gov.nfse.cnc.municipio.model"
      invoker_package="br.gov.nfse.cnc.municipio.client"
      ;;
    prod-cnc-recepcao)
      api_package="br.gov.nfse.cnc.recepcao.api"
      model_package="br.gov.nfse.cnc.recepcao.model"
      invoker_package="br.gov.nfse.cnc.recepcao.client"
      ;;
    prod-danfse)
      api_package="br.gov.nfse.danfse.api"
      model_package="br.gov.nfse.danfse.model"
      invoker_package="br.gov.nfse.danfse.client"
      ;;
    prod-sefin-nacional)
      api_package="br.gov.nfse.sefin.api"
      model_package="br.gov.nfse.sefin.model"
      invoker_package="br.gov.nfse.sefin.client"
      ;;
    *)
      echo "Warning: Unknown spec file: $spec_name"
      return 1
      ;;
  esac

  echo ""
  echo "Generating client for: $spec_name"
  echo "  API Package:     $api_package"
  echo "  Model Package:   $model_package"
  echo "  Invoker Package: $invoker_package"
  echo "  Output: $OUTPUT_BASE/$spec_name"

  openapi-generator generate \
    -i "$spec_file" \
    -g java \
    -o "$OUTPUT_BASE/$spec_name" \
    --library native \
    --api-package "$api_package" \
    --model-package "$model_package" \
    --invoker-package "$invoker_package" \
    --additional-properties=\
dateLibrary=java8,\
java11=true,\
hideGenerationTimestamp=true,\
useJakartaEe=false,\
serializationLibrary=jackson,\
useRuntimeException=true,\
supportStreaming=false

  if [ $? -eq 0 ]; then
    echo "✓ Successfully generated client for $spec_name"
  else
    echo "✗ Failed to generate client for $spec_name"
    return 1
  fi
}

# Generate clients for all spec files
for spec_file in "$SPECS_DIR"/*.json; do
  if [ -f "$spec_file" ]; then
    generate_client "$spec_file"
  fi
done

echo ""
echo "================================"
echo "Client generation completed!"
echo "Generated clients are in: $OUTPUT_BASE/"
