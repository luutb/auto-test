"""
Data Helpers - Utility functions for test data management
"""
import yaml
import os
import random
import string
from datetime import datetime


def load_yaml_file(file_path: str) -> dict:
    """Load and parse YAML file"""
    with open(file_path, 'r', encoding='utf-8') as file:
        return yaml.safe_load(file)


def load_credentials(env: str = 'dev') -> dict:
    """Load credentials from YAML file"""
    base_path = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    cred_path = os.path.join(base_path, 'data', 'credentials', 'credentials.yaml')
    return load_yaml_file(cred_path)


def load_test_data(file_name: str) -> dict:
    """Load test data from YAML file"""
    base_path = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    data_path = os.path.join(base_path, 'data', 'testdata', file_name)
    return load_yaml_file(data_path)


def generate_random_string(length: int = 8) -> str:
    """Generate random alphanumeric string"""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=length))


def generate_random_email() -> str:
    """Generate random email address"""
    random_str = generate_random_string(8).lower()
    return f"test_{random_str}@example.com"


def generate_random_phone() -> str:
    """Generate random Vietnamese phone number"""
    return f"09{random.randint(10000000, 99999999)}"


def get_timestamp() -> str:
    """Get current timestamp string"""
    return datetime.now().strftime('%Y%m%d_%H%M%S')


def generate_unique_id() -> str:
    """Generate unique ID for test data"""
    timestamp = datetime.now().strftime('%Y%m%d%H%M%S')
    random_str = generate_random_string(4)
    return f"{timestamp}_{random_str}"


class TestDataManager:
    """Manager class for test data operations"""

    def __init__(self):
        self.credentials = None
        self.test_data = {}

    def load_all_data(self):
        """Load all test data files"""
        self.credentials = load_credentials()
        self.test_data['products'] = load_test_data('test_products.yaml')

    def get_valid_user(self, user_type: str = 'standard_user') -> dict:
        """Get valid user credentials"""
        if not self.credentials:
            self.load_all_data()
        return self.credentials.get('valid_users', {}).get(user_type, {})

    def get_invalid_user(self, user_type: str = 'invalid_email') -> dict:
        """Get invalid user credentials for negative testing"""
        if not self.credentials:
            self.load_all_data()
        return self.credentials.get('invalid_users', {}).get(user_type, {})

    def get_product(self, product_id: str) -> dict:
        """Get product test data"""
        if 'products' not in self.test_data:
            self.load_all_data()
        return self.test_data.get('products', {}).get('products', {}).get(product_id, {})
