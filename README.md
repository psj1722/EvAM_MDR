This repository contains the analysis code of **evolutionary accumulation modelling (EvAM) by HyperTraPS-CT** used for the study of **multidrug-resistant tuberculosis (MDR-TB)** clinical isolates from Weifang, China. 

The HyperTraPS-CT machinery is described here (https://github.com/StochasticBiology/EvAM-MDR/tree/main; https://github.com/StochasticBiology/hypertrapsct)[1,2,3].

**Data**

weifang_dst.xlsx: phenotype DST information of strains；
isolation_data.RDate: isolation dates of strains;
outfile2.nwk: the phylogenetic tree constructed by iQtree2.

**Scripts**

bactdating.R: Temporal evolutionary dynamics to Optimize Tree;
EvAM_MDR.R: Evolutionary Accumulation Modelling (EvAM) using the HyperTraPS-CT framework to infer the order and co-occurrence structure of resistance-associated variants among MDR isolates

References

[1] Renz, J., Dauda, K.A., Aga, O.N., Diaz-Uriarte, R., Löhr, I.H., Blomberg, B. and Johnston, I.G., 2025. Evolutionary accumulation modeling in AMR: machine learning to infer and predict evolutionary dynamics of multi-drug resistance. Mbio, 16(6), pp.e00488-25. 

[2] Aga, O.N., Brun, M., Dauda, K.A., Diaz-Uriarte, R., Giannakis, K. and Johnston, I.G., 2024. HyperTraPS-CT: Inference and prediction for accumulation pathways with flexible data and model structures. PLOS Computational Biology, 20(9), p.e1012393. https://doi.org/10.1371/journal.pcbi.1012393.

[3] Greenbury SF, Barahona M, Johnston IG. HyperTraPS: Inferring Probabilistic Patterns of Trait Acquisition in Evolutionary and Disease Progression Pathways. Cell Syst. 2020 Jan 22;10(1):39-51.e10. 
