# Family Tree Logical Inference in Prolog

This project demonstrates how **Prolog** can represent and infer family relationships using logic and recursion instead of traditional control flow.  
The system defines a small three-generation family and uses declarative rules to determine parent, grandparent, sibling, cousin, and descendant relationships.

Prolog operates on logical facts and rules rather than telling the computer *how* to perform a task, it simply declares *what is true*.  
From these truths, the inference engine automatically discovers new relationships by applying logical reasoning.


## How to Run

###  Option 1: Run Locally (Recommended)
1. Install **SWI-Prolog** from:  
   [https://www.swi-prolog.org/Download.html](https://www.swi-prolog.org/Download.html)
2. Save the Prolog file as `family_tree.pl`.
3. Open your terminal or command prompt.
4. Start the Prolog interpreter:
   ```bash
   swipl
   ```
5. Load the program:
   ```prolog
   ?- [family_tree].
   ```
6. Run your queries one at a time, for example:
   ```prolog
   ?- grandparent(john, alex).
   ?- descendant(X, john).
   ```


### Option 2 : Run Online (No Installation)
You can run the project directly in your browser using **SWISH**:

1. Visit **[SWISH Online Prolog](https://swish.swi-prolog.org)**
2. Paste the contents of `family_tree.pl` into the left code panel.
3. Click **Run!**
4. Type your queries (without `?-`) and press **Enter**, for example:
   ```
   grandparent(john, alex).
   descendant(X, john).
   ```


##  Learning Focus
- **Declarative reasoning:** Describes relationships instead of procedures.  
- **Logical inference:** Prolog automatically deduces indirect links.  
- **Recursion:** Finds descendants and extended family through multi-generation traversal.  
