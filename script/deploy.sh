set -e
echo "Hospital Management Deployment"

if ! command -v docker &> /dev/null; then
   echo"ERROR: Docker Is Not Installed. "
   exit 1
fi 

if ! docker compose version &> /dev/null; then
   echo"ERROR: Docker Compose Is unavailable. "
   exit 1
fi

cd "$(dirname "$0")/.."

if [ ! -f .env ]; then
    echo "ERROR: .env File Not Found. "
    exit 1
fi

echo "Building Application.... "

docker compose build

echo "Starting Containers... "

docker compose up -d

echo "Checkong Containers Status...."

docker compose ps

echo "Deployment Completed.."

echo "Application URL: http://localhost:8080"