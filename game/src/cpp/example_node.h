#ifndef GAME_TEMPLATE_EXAMPLE_NODE_H
#define GAME_TEMPLATE_EXAMPLE_NODE_H

#include <godot_cpp/classes/node.hpp>

namespace godot {

// Proves the GDExtension boundary works — call `ExampleNode.ping()` from
// GDScript and expect "pong" back. Delete once real native code lands here.
class ExampleNode : public Node {
    GDCLASS(ExampleNode, Node)

protected:
    static void _bind_methods();

public:
    String ping() const;
};

}  // namespace godot

#endif  // GAME_TEMPLATE_EXAMPLE_NODE_H
