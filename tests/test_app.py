import pytest
from app import app, db, BlogPost

@pytest.fixture
def client():
    app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///:memory:'
    app.config['TESTING'] = True
    
    with app.test_client() as client:
        with app.app_context():
            db.create_all()
            yield client
            db.session.remove()
            db.drop_all()

def test_index_page(client):
    response = client.get('/')
    assert response.status_code == 200

def test_add_post(client):
    response = client.post('/add', data={
        'title': 'Test Post',
        'content': 'Test Content'
    }, follow_redirects=True)
    assert response.status_code == 200
    
    with app.app_context():
        post = BlogPost.query.first()
        assert post.title == 'Test Post'
        assert post.content == 'Test Content'
