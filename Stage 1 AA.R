my_gene <- 'GCTCCGGAATgcacct'

gc_percent <- function(my_gene){
  
  #to upper case
  my_gene <- toupper( my_gene )
  
  #split them
  my_gene <- strsplit(x = my_gene, split = "")[[1]]
  
  gc_total <- 0
  
  
  for (x in my_gene) {
    if(x == 'G' | x == 'C')
      gc_total <- gc_total + 1
  }
  
  total <- length(my_gene) 
  
  #gc percentage
  gc_percentage <- (gc_total/total) * 100
  
  return(gc_percentage)
}

