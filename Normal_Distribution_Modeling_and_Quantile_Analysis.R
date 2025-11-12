##### R Project 4: Normal Distribution
##### Name: Akshada Dharrao 

##### TITLE: Visualizing Probability: Normal Distribution Modeling and Quantile Analysis in R

##### SUMMARY: This R project analyzes the normal distribution. It generates and plots the PDF (N(0,1)) 
#and the CDF (N(690,20)). It demonstrates core statistical programming skills by finding and visualizing 
#quantiles using qnorm() to solve probability problems and interpret the behavior of the distribution.

##### LEARNING OUTCOMES:
# 1. Probability Density Function
# 2. Cumulative Distribution Function
# 3. Quantile and Percentile Calculation
# 4. Data Visualization and Interpretation


#############################
###### PART 1 ###############
###### GRAPH  ###############
#############################

## DENSITY FUNCTION
	## C1: Create x-values - code
	part1_x <- seq(from = -3.60, to = 3.60, by = 0.0025)

	## C2: Create y-values - code
	part1_y <- dnorm(part1_x, mean = 0, sd = 1)

	## C3: Create Plot - code
	## Remember to save your plot and also submit it to Gradescope.
	plot(part1_x, part1_y, 
		type="l", col= "chocolate4", 
		main="PDF: Standard Normal Distribution", 
		xlab = "Variable", ylab = "Density")


#############################
###### PART 1 ###############
###### QUESTIONS  ###########
#############################

## Question 4: Largest approximate y value
	# Answer: The largest y-value is approximately 0.4.

## Question 5: Why stop at the x-values from C1 instead of something like -1 and +1?
	# Answer: The standard normal distribution is a bell-shaped curve that extends infinitely in both directions. 
	# Though majority of the data is centered around the mean, there is still some percentage of the area by the 
	# tails which cannot be ignored. Stopping at -1 and 1 would only show the central portion of the curve hence, 
	# incomplete. Keeping the tails -3.6 and 3.6 we can capture approximately 99.5% of the data. 

## Question 6: When calculating a probability, how would this be represented on the graph?
	# Answer: The area under the curve represents the probability. So when visually analyzing the distribution you can look at the region. The larger it is the higher the probability of it occuring while the smaller it is the lower the probability is. You can also visualize how far a data point is from the mean. 

## Question 7: Standard Normal Questions
	## a) What is the mean and variance of the standard normal distribution?
			## Mean = 0
			## Variance = 1
	
	## b) What random variable abbreviation do we usually use to represent the standard normal distribution?
			## Answer: The RV abbreviation we usually use to represent the standard normal distribution is Z.

	## c) Based on graph in Part 1, what do the values on the horizontal axis represent?
			## Answer: The values on the X-Axis represents the variable of different outcomes. In this case, the outcome / variable is merely X-Values ranging from -3.6 to 3.6.  



#############################
###### PART 2 ###############
###### GRAPH  ###############
#############################

## CUMULATIVE DISTRIBUTION FUNCTION
## X ~ N(mean = 690 variance = 20) (see PDF for mean and variance values)

	## C8: Create x-values - code
	part2_x <- seq(from= 620, to= 758, by= 6)

	## C9: Create y-values - code
	part2_y <- pnorm(part2_x, mean= 690, sd=20)

	## C10: Create Plot - code
	plot(part2_x, part2_y, 
		type="l", lty=1, 
		col="deeppink3", 
		main="CDF: Normal Distribution", 
		xlab="x-values", ylab="Cumulative Probability P(X <= x)")

	## C11: Cumulative Probabilities - code
	cumulative_prob <- c(0.24, 0.28, 0.50, 0.72, 0.76)

	## C12: Find x-values associated with cumulative probabilities - code
	quantiles <- qnorm(cumulative_prob, mean = 690, sd = 20)

	## C13: Overlay points on plot - code
	points(quantiles, cumulative_prob, pch=23, bg="antiquewhite3")

	## C14: Add text at each point - code
	text(x = quantiles, y = cumulative_prob, labels = paste("(", round(quantiles,2), ", ", cumulative_prob,")", sep = ""), pos = 4)

	## Remember to save your plot and also submit it to Gradescope.  <- this is the only plot from Part 2 you need to submit.



#############################
###### PART 2 ###############
###### QUESTIONS  ###########
#############################

## Question 15: What do the y-values approach as x goes to +/- infinity?
	# As x goes towards -infinity: 
	As x goes to negative infinity, the y-value approaches 0.

	# As x goes towards +infinity: 
	As x goes to positive infinity, the y-value approaches 1.

## Question 16: Pick one of the points on your graph from Part 2.  Write a probability statement involving the $x$- and $y$- coordinate values that describes how they relate to each other. Do not use the value corresponding to y = 0.5.

	# Point you will use: 
	(704.13, 0.76)

	# Probability Statement: 
	There is a 76% probability that X is the value 704.13.

## Question 17: Create and solve your own probability problem.
## Start with the Normal Distribution you were provided with in Part 2.
## Must be of the form where you solve for a particular value, given the probability.
## Do not use any of the points from Q16.
## Do not use the mean value (meaning the point corresponding to the mean; still use the mu provided when doing your calculation).
## Include your code and your final answer.
## Do NOT use a table or your calculator.

	# Question: Find the x-value such that 90% of the data falls below it in the normal dist (90th percentile)

	# Code:
	qnorm(0.90, mean= 690, sd= 20)

	# Answer: 
	715.63
