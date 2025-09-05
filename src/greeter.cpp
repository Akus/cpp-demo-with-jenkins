#include "greeter.h"
#include <iostream>

Greeter::Greeter(const std::string& name) : name_(name) {}

void Greeter::say_hello() {
    std::cout << "Hello, " << name_ << "!" << std::endl;
}