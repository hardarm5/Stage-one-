**step-by-step recipe of how the protein weight calculator task in R was solved**

**Step 1:** Designing the function:

I created a function called "protein_wt" that accepted "prot_name" as input by default

**Step 2:** Assigning the amino acid weight

The first step was to transform the provided amino acid table into a format that R can interact with. This is done by assigning each molecular weight to its corresponding letter representing the amino acid.

**Step 3:** Ensuring all is in upper case:

This is done using the "toupper" function to ensure all protein names input will be read in upper case

**Step 4:** Separating the protein into individual amino acids:

This is done using the "string split" function, which helps separate each amino acid and ensures that the values are added individually.

**Step 5:** Checking if the vectors are present in the sets

This helps to detect the presence of any invalid character (such as B, X, Z, or numbers), which should cause the function to return 0.

I implemented this check by testing whether all letters in the sequence exist in the amino acid weight table by using the "if".

**Step 6:** summing the amino acid molecular weights that make up the protein together:

The function "sum" is used to calculate the protein weights in Dalton for any valid request.

**Step 7:** Converting the weight to kilodaltons

The weight of the protein calculated is divided by 1000, and the final value is returned by the function.
