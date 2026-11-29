# Overview

One of my goals is to understand different programming paradigms. I have expierence with declaratice, procederal and object oriented programming but have not yet done much with functional programming languages. I chose a functional programming language called elixir to start with. I was very interesting to see how the language uses immuatability in order to avoid shared mutable state and make testing much easier. 

This is a dispatch worker concurrency pattern that I plan to implement in a distributed robotics system. The dispatcher will receive commands for the different components on its machine from a queue which receives commands from the network. THe dispatcher will then forward those commands to the correct component which will execute them concurrently with the other components.

My purpose in writing this software was to understand the concurrency model of elixir and see how message passing works between processes. This helped me see how state can be made without mutability through recursion. 

[Software Demo Video](http://youtube.link.goes.here)

# Development Environment

Elixir Version: 1.18

Erlang BEAM VM

# Useful Websites

* [Elixir Official Documentation](https://elixir-lang.org/docs/)
* [Elixir Getting Started Guide](https://elixir-lang.org/docs/)

# Future Work

{Make a list of things that you need to fix, improve, and add in the future.}
* Add Component Implementations
* Add logging
* Implement distributed communication