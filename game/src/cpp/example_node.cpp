#include "example_node.h"

using namespace godot;

void ExampleNode::_bind_methods() {
    ClassDB::bind_method(D_METHOD("ping"), &ExampleNode::ping);
}

String ExampleNode::ping() const {
    return "pong";
}
