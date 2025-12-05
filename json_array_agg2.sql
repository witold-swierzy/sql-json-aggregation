create or replace type json_arr_impl2 as object
(
  elements vc_arr_type,
  
  constructor function json_arr_impl2
  return self as result,
  
  constructor function json_arr_impl2(elem json)
  return self as result,
  
  static function ODCIAggregateInitialize(sctx IN OUT json_arr_impl2) 
                                          return number,
  
  member function ODCIAggregateIterate(self IN OUT json_arr_impl2, 
                                       value IN json) 
                                       return number,
  
  member function ODCIAggregateTerminate(self IN json_arr_impl2, 
                                         returnValue OUT JSON, 
                                         flags IN number) 
                                         return number,
  
  member function ODCIAggregateMerge(self IN OUT json_arr_impl2, 
                                     ctx2 IN json_arr_impl2) 
                                     return number
);
/

create or replace type body json_arr_impl2 is 

  constructor function json_arr_impl2
  return self as result
  is
  begin
    elements := vc_arr_type();
    return;
  end;

  constructor function json_arr_impl2(elem json)
  return self as result
  is
  begin
    elements := vc_arr_type();
    if length(elem) <> 0 then
        elements.extend;
        elements(elements.count) := json_serialize(elem);
    end if;
    return;
  end;

  static function ODCIAggregateInitialize(sctx IN OUT json_arr_impl2) 
                                          return number 
  is 
  begin
    sctx := json_arr_impl2;
    return ODCIConst.Success;
  end;

  member function ODCIAggregateIterate(self IN OUT json_arr_impl2, 
                                       value IN json) 
                                       return number 
  is
  begin
	elements.extend;
	elements(elements.count) := json_serialize(value);
    return ODCIConst.Success;
  end;

  member function ODCIAggregateTerminate(self IN json_arr_impl2,
                                         returnValue OUT JSON, 
                                         flags IN number) 
                                         return number 
  is
  	jclob clob := '[';
  begin
    for i in 1..elements.count loop
        jclob := jclob || elements(i);
        if i < elements.count then
            jclob := jclob ||',';
        end if;
    end loop;
    jclob := jclob || ']';
    returnValue := json(jclob);
    
    return ODCIConst.Success;
  end;

  member function ODCIAggregateMerge(self IN OUT json_arr_impl2, 
                                     ctx2 IN json_arr_impl2) 
                                     return number 
  is
  begin
    return ODCIConst.Success;
  end;
end;
/

CREATE OR REPLACE FUNCTION json_array_agg2(input json) RETURN json
PARALLEL_ENABLE AGGREGATE USING json_arr_impl2;
/
