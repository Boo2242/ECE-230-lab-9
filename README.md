# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names
Lance Thrall       Calvin McKee

## Summary
In this lab we set up a series of D-latches that enabled us to store 8 bits of data. We used demuxes to select between latches and enable
them for writing, allowing us to set data that would persist after switching to other latches. These D-latches output their data to LEDs via 
a multiplexer at the end.

## Lab Questions

###  Why can we not just use structural Verilog to implement latches?
Structural verilog would result in sequential updating of values without propagating through all variables. This would mean that 
updates variables are all updated at the next signal change rather than immediately being synced when the change is made.

### What is the meaning of always @(*) in a sensitivity block?
It means that the code within the block will be run whenever any variable included in the brackets is updated. Any change in value will
trigger the block.

### What importance is memory to digital circuits?
Memory enables data to be stored and accessed later. This opens up all sorts of things such as file storing, the ability to reference past inputs
at a later time, and overall means that input can be provided once rather than needing to be a constant signal.
