df = read.csv("League_Items.csv")

df$TAGS = 0*c(1:nrow(df))
df$TAGS

tags_vector = c("HP","AR","MR","AD","AS","CRIT","AP","AH","MANA","H&SP","MP5","LETH")
test2=0*(1:12)
key_vector = c("HP","AR","MR","AD","AS","CRIT","AP","AH","MANA","H&SP","MP5","LETH")

for (j in 1:191) {
  for (i in 1:12) {
    tags_vector[i] = df[j,4+i]
    if (is.na(tags_vector[i]) == F  ) {
      test2[i]=TRUE
    } else{
      test2[i]=FALSE
    }
  }
  
  df[j,30] = paste(key_vector[as.logical(test2)], collapse = " ")
  
}

test2
tags_vector

df= df |> select(Item.Name,TAGS)
