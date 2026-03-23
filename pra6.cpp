#include <iostream>
using namespace std;

string str;
int i = 0;


bool S();
bool L();
bool Lprime();


bool match(char expected) {
    if (str[i] == expected) {
        i++;
        return true;
    }
    return false;
}


bool S() {
    if (match('a')) {
        return true;
    }

    if (match('(')) {
        if (L()) {
            if (match(')')) {
                return true;
            }
        }
    }

    return false;
}


bool L() {
    if (S()) {
        return Lprime();
    }
    return false;
}


bool Lprime() {
    if (match(',')) {
        if (S()) {
            return Lprime();
        }
        return false;
    }
    return true; 
}

int main() {
    cout << "Enter string: ";
    cin >> str;

    if (S() && i == str.length())
        cout << "Valid string";
    else
        cout << "Invalid string";

    return 0;
}