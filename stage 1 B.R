protein_wt <- function(prot_name = 'ADAM'){
  aa_mol_wt <- c('A' = 89.09,  'R' = 174.20, 'N' = 132.12, 'D' = 133.10,
                 'C' = 121.15, 'E' = 147.13, 'Q' = 146.15, 'G' = 75.07,
                 'H' = 155.16, 'I' = 131.18, 'L' = 131.18, 'K' = 146.19,
                 'M' = 149.21, 'F' = 165.19, 'P' = 115.13, 'S' = 105.09,
                 'T' = 119.12, 'W' = 204.23, 'Y' = 181.19, 'V' = 117.15)
  
  #ensuring all is in upper case
  prot_name <- toupper(prot_name)
  
  #split them
  prot_name <- strsplit(prot_name, split = "")[[1]]
  
  #check if the vectors are present in the sets
  
    if(!all(prot_name %in% names(aa_mol_wt))) {
      return(0)
    }
  
  #sum the amino acid mol wt together
  
  total_wt_da <- sum(aa_mol_wt[prot_name])
  
  #convert it to KDa
  total_wt_kda <- total_wt_da/1000
  
   return(total_wt_kda)
  }
  
