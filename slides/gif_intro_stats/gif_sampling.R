
    





make_plot = function(delay_sleep = 0){
  
  # define population
  sex_vec = c(rep(1,226), rep(0,151))
  length(sex_vec)
  sex_vec_mat = matrix(sex_vec, nrow  = 13, ncol = 29)
  
  
  
  # sample
  for(n_sample in c(20,100,200,300)){
    vec_sample = c(rep(1, n_sample), rep(0, 377-n_sample))
    n_iter = 15
    
    # define empty p_hat_vec
    p_hat_vec = c()
    
    for(iter_i in seq(n_iter)){
      
      # define layout
      layout(matrix(c(1,1,1,1,2), nrow = 1, ncol = 5))
      
      # clean plotting space
      plot.new()
      plot.window(xlim = c(0,30), ylim = c( 00,32))
      set.seed(123 + iter_i)
      sampled = sample(vec_sample, size = length(vec_sample))
      sampled_mat =  matrix(sampled, nrow  = 13, ncol = 29)
      
      # plot pop plus the sampled ones
      delta = 4
      text(x = 7 + delta, y = 32 ,labels = "Population", cex = 3)
      sampled_female_counter = 0
      sample_vec = c()
      for(i in seq(29)){
        for(j in seq(13)){
          if(sex_vec_mat[j,i] == 1){
            points(j+delta,i, col = "blue", pch = 16)
          }else if(sex_vec_mat[j,i] == 0){
            points(j+delta,i, col = "red", pch = 16)
          }
          if(sampled_mat[j,i] == 1){
            points(j+delta,i, col = "black", cex= 2.5, pch = 1)
            sample_vec = c(sample_vec, sex_vec_mat[j,i])
            
            # count if a woman
            if(sex_vec_mat[j,i] == 1){
              sampled_female_counter = sampled_female_counter+1
            }
          }
        }
      }
      
      
      legend("bottomleft", col = c("blue", "red", "black"), pt.cex = c(1,1,2.5), cex = 1.5, 
             pch = c(16,16,1), bty = "n",
             legend= c("Female", "Male", "Sampled"))
      
      
      # write summary
      delta2 = delta+2
      delta_txt = 2
      text(x = 20 + delta2, y = 19 ,labels = paste("Sample size: ", n_sample), cex = 2)
      text(x = 20 + delta2, y = 17 ,labels = paste("Iteration:", iter_i), cex = 2)
      
      text(x = 20 + delta2, y = 15-delta_txt ,labels = bquote("Nbr of women in sample: " ~ .(sum(sample_vec))), cex = 1.5)
      text(x = 20 + delta2, y = 13-delta_txt ,labels = bquote(hat(p) ~ "=" ~ .(mean(sample_vec)))  ,cex = 1.5)
      
      
      # store p_hat
      p_hat = mean(sample_vec)
      p_hat_vec[iter_i] = p_hat
      boxplot(p_hat_vec, add = F, main = bquote("Distribution of "~ hat(p)), ylim = c(0.4, 0.8))
      beeswarm::beeswarm(p_hat_vec, add = T, pch = 16)
      points(p_hat_vec[iter_i], cex=1.3, col = "darkorange", pch = 16)
      abline(h = 226 / 377, col = "blue4")
      Sys.sleep(delay_sleep)

  
      
    }
    
  }
  
  
}


#make_plot(delay_sleep = .1)

library(gifski)
gif_file <- save_gif(make_plot(), width = 900, height = 550, delay = .8, res = 92)
utils::browseURL(gif_file)


# code sample

# sample_size = c(50,100,200,300)
# pop = c(rep(1,226), rep(0,151))
# iter = 100
# phat_mat = matrix(NA, ncol = iter, nrow = length(sample_size))
# counter = 12345
# for(sample_size_i in sample_size){
#   for(iter_i in seq(iter)){
#     # draw sample
#     set.seed(counter)
#     sample_i = sample(pop, size = sample_size_i)
#     # compute phat
#     phat_i = mean(sample_i)
#     counter = counter+1
#     # save phat
#     phat_mat[which(sample_size == sample_size_i), iter_i] = phat_i
#   }
# }
# 
# 
# boxplot(phat_mat, use.cols = F, names=c("50", "100", "200", "300"),
#         ylab = expression(hat(p)),xlab = "Sample size", 
#         main= bquote("Distribution of " ~ hat(p)))
# abline(h = mean(pop), col = "blue4")

