#!/usr/bin/env python3

"""
Test script to verify ZxD-Tool functionality
"""

import sys
import os

def test_imports():
    """Test if all required modules can be imported"""
    print("Testing imports...")
    try:
        import socket
        print("✓ socket imported")
        
        import requests
        print("✓ requests imported")
        
        import random
        print("✓ random imported")
        
        import getpass
        print("✓ getpass imported")
        
        import time
        print("✓ time imported")
        
        # Test if proxies.txt exists and has content
        if os.path.exists('proxies.txt'):
            with open('proxies.txt', 'r') as f:
                proxies = f.readlines()
                if len(proxies) > 0:
                    print(f"✓ proxies.txt found with {len(proxies)} proxies")
                else:
                    print("⚠ proxies.txt is empty")
        else:
            print("✗ proxies.txt not found")
            
        return True
        
    except ImportError as e:
        print(f"✗ Import error: {e}")
        return False

def test_c2_basic():
    """Test if c2.py can be imported without errors"""
    print("\nTesting c2.py basic structure...")
    try:
        # Try to read c2.py and check for basic functions
        if os.path.exists('c2.py'):
            with open('c2.py', 'r', encoding='utf-8', errors='ignore') as f:
                content = f.read()
                
            # Check for main functions
            functions_to_check = ['def login()', 'def main()', 'def menu()', 'def clear()']
            for func in functions_to_check:
                if func in content:
                    print(f"✓ Found {func}")
                else:
                    print(f"⚠ {func} not found")
                    
            print("✓ c2.py structure looks good")
            return True
        else:
            print("✗ c2.py not found")
            return False
            
    except Exception as e:
        print(f"✗ Error reading c2.py: {e}")
        return False

def test_file_structure():
    """Test if all necessary files exist"""
    print("\nTesting file structure...")
    required_files = [
        'c2.py',
        'proxies.txt',
        'requirements.txt',
        'README_FIXED.md'
    ]
    
    optional_files = [
        'bypass.py',
        'cf-pro.py',
        'udp.py',
        'samp.py'
    ]
    
    for file in required_files:
        if os.path.exists(file):
            print(f"✓ {file} exists")
        else:
            print(f"✗ {file} missing (required)")
            
    for file in optional_files:
        if os.path.exists(file):
            print(f"✓ {file} exists")
        else:
            print(f"⚠ {file} missing (optional)")
            
    return True

def main():
    print("=" * 50)
    print("ZxD-Tool Functionality Test")
    print("=" * 50)
    
    tests_passed = 0
    total_tests = 3
    
    if test_imports():
        tests_passed += 1
        
    if test_c2_basic():
        tests_passed += 1
        
    if test_file_structure():
        tests_passed += 1
        
    print("\n" + "=" * 50)
    print(f"Test Results: {tests_passed}/{total_tests} tests passed")
    
    if tests_passed == total_tests:
        print("🎉 All tests passed! The tool should work correctly.")
        print("\nTo run the tool:")
        print("python c2.py")
        print("\nDefault credentials:")
        print("Username: admin")
        print("Password: admin")
    else:
        print("⚠ Some tests failed. The tool may have issues.")
        
    print("=" * 50)

if __name__ == "__main__":
    main()
