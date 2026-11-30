# Tabs

## Reference
Baker, R.D, Ebert, G.L., Weida, R., Another Look at Bruen Chains. J. Comb. Theory Ser. A 48:77-90, 1988.

## Instance Data
label
=====
Type: String
Description: Index describing which tab to construct. Generically, the format is q-src-type-index, where q is the order of the circle geometry in which the base chains lie; src is either BEW, indicating Baker-Ebert-Weida, or WD for this webs database; type is single, double, triple or cross; and index is a 1-up indicator distinguishing nests that otherwise have identical provenance. In cases where there are two possible chains in a given order, that will be indicated as part of the type. For example, when q=7, a type BKdouble indicates a double tab with the first chain being of Bruen type, and the second of Korchmaros type.

### Example
```json
{"label":"5-BEW-single-1"}
```

## Implementation

### Function

tabsImplementation(label);

### Input

label: a string as described above

### Output

If successful, a web representing the result of the indexed tab construction.

### Notes
Every nest constructed here is covered by the more general symmetric difference construction, but ultimately every nest thus constructed has already been found as part of our search. The goal of this implementation is to document provenance of constructions where possible.