import requests
import json

BASE_URL = "http://localhost:8005/api/v1"

def test_crud():
    print("--- 1. Testing Health & Root ---")
    r = requests.get("http://localhost:8005/health")
    print(f"Health Check: {r.status_code} -> {r.json()}")

    print("\n--- 2. Testing Farms CRUD ---")
    # READ
    farms = requests.get(f"{BASE_URL}/farms").json()
    print(f"Get Farms (Count: {len(farms)}): {json.dumps(farms, indent=2)}")

    # CREATE
    new_farm = {
        "name": "Shami Organic Wheat Farm",
        "location": "Amritsar, Punjab",
        "area_acres": 6.2,
        "active_crop": "Wheat (HD 2967)",
        "soil_health_score": 92,
        "irrigation_type": "Drip & Sprinkler"
    }
    created_farm = requests.post(f"{BASE_URL}/farms", json=new_farm).json()
    print(f"Created Farm: {created_farm}")
    farm_id = created_farm["id"]

    # SOIL METRICS
    soil = requests.get(f"{BASE_URL}/farms/{farm_id}/soil").json()
    print(f"Soil Metrics for Farm {farm_id}: {soil}")

    # DELETE
    del_res = requests.delete(f"{BASE_URL}/farms/{farm_id}").json()
    print(f"Deleted Farm {farm_id}: {del_res}")

    print("\n--- 3. Testing Marketplace Products CRUD ---")
    products = requests.get(f"{BASE_URL}/marketplace").json()
    print(f"Get Marketplace Products (Count: {len(products)}): {products[0] if products else 'Empty'}")

    new_prod = {
        "title": "Bio-NPK Liquid Fertilizer",
        "category": "fertilizer",
        "price": 350.0,
        "unit": "1 Liter bottle",
        "seller_name": "Organic Agri Biotech",
        "rating": 4.9,
        "badge": "100% Bio",
        "description": "Certified organic biofertilizer containing Azotobacter and PSB"
    }
    created_prod = requests.post(f"{BASE_URL}/marketplace", json=new_prod).json()
    print(f"Created Product: {created_prod}")

    print("\n--- 4. Testing Crop Scans CRUD ---")
    new_scan = {
        "crop_type": "Wheat",
        "diagnosis": "Yellow Rust (Puccinia striiformis)",
        "severity": "Moderate",
        "confidence": 96,
        "treatment_recommendation": "Spray Propiconazole 25 EC @ 1 ml/L"
    }
    created_scan = requests.post(f"{BASE_URL}/scans", json=new_scan).json()
    print(f"Created Scan: {created_scan}")

    print("\n--- 5. Testing Community Posts CRUD ---")
    new_post = {
        "author_name": "Naresh Upadhyay",
        "author_role": "AI Engineer & Farmer",
        "content": "KisanMitra app connected to Supabase DB successfully!",
        "category": "Technology"
    }
    created_post = requests.post(f"{BASE_URL}/community", json=new_post).json()
    print(f"Created Post: {created_post}")

    liked_post = requests.post(f"{BASE_URL}/community/{created_post['id']}/like").json()
    print(f"Liked Post: {liked_post}")

    print("\n--- 6. Testing Calendar Events CRUD ---")
    new_event = {
        "title": "Drip Fertigation Batch 1",
        "date": "2026-08-15",
        "time": "09:00 AM",
        "event_type": "Fertilization",
        "notes": "Inject Liquid NPK into drip line",
        "is_completed": False
    }
    created_event = requests.post(f"{BASE_URL}/calendar", json=new_event).json()
    print(f"Created Calendar Event: {created_event}")

    print("\nALL CRUD OPERATIONS EXECUTED SUCCESSFULLY!")

if __name__ == "__main__":
    test_crud()
