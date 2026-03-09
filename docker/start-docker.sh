#!/bin/bash
echo "🚀 Iniciando Inferno (herramienta de pruebas FHIR)..."
echo "📦 Imagen: infernocommunity/inferno:latest"
echo "🔌 Puerto: 4567"
echo "==================================="

# Detener y eliminar contenedor existente si lo hay
echo "🧹 Limpiando contenedores anteriores..."
docker stop inferno 2>/dev/null
docker rm inferno 2>/dev/null

# Iniciar Inferno
echo "🐳 Descargando e iniciando contenedor..."
docker run -d --name inferno -p 4567:4567 infernocommunity/inferno:latest

echo "⏳ Esperando 15 segundos para que inicie..."
sleep 15

echo "==================================="
echo "✅ Inferno debería estar disponible en: http://localhost:4567"
echo "📝 Para ver los logs en tiempo real: docker logs -f inferno"
echo "🛑 Para detener: ./stop-docker.sh"
echo "==================================="

# Mostrar los logs recientes
echo "📋 Últimos logs:"
docker logs --tail 20 inferno