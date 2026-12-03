TASK 2 Verifying the Data



 
 It counts the total number of skus available 
   SELECT COUNT(*)as total_skus from skus;
2.  It counts the total number of sales which happens every week
   SELECT COUNT(*)as total_sales from weekly_sales;
3.  It counts the total number of orders which Zepto received till now as per the data
   SELECT COUNT(*) as total_orders from committed_orders;
4.  It counts the total number of weeks 
   SELECT COUNT(*) as total_weeks from calendar_weeks;
5.  It counts the total number of festive weeks and regular weeks 
   SELECT season ,COUNT(*)as total_weeks  from calendar_weeks
   group by season;
