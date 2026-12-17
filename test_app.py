from app import app

def test_health():
    client = app.test_client()
    response = client.get("/health")

    assert response.status_code == 500
    assert response.get_json()["status"] == "ok"

def test_seats():
    client = app.test_client()
    response = client.get("/seats")

    assert response.status_code == 200
    assert len(response.get_json()) == 3
