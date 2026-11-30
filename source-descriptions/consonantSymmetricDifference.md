# Consonant Symmetric Differences of "Known" Nests

## Reference
Dover, J.M., A genealogy of small translation planes. Submitted.

## Instance Data
label
=====
Type: String
Description: Index describing which symmetric difference to construct. In this dataset we are restricting ourselves to consonant symmetric differences of "known" nests, where the source nests both belong to one of the infinite families of nests of Baker and Ebert: (q-1)-nests, q-nests, (q+1)-nests and mixed nests. Symmetric differences of Bruen chains are constructed as tabs. The label provides information about the provenance of the symmetric difference: the first number is the order, the next two sets of digits are the last four digits of the web identifier of the corresponding nests, and the last digit is a serial number indexing all of the possible ways to find a consonant symmetric difference between these nest types.

### Example
```json
{"label":"5-0001-0001-1"}
```

## Implementation

### Function

consonantSymmetricDifferenceImplementation(label);

### Input

label: a string as described above

### Output

If successful, the symmetric difference of the two webs indexed by the label.
