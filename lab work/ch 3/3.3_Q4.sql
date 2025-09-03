--retrive students who scored more then class avg 
select * from exam_result
where Marks> (select avg(marks) from exam_result);