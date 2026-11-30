function p = makeParam(value, datatype, storageClass)
p = Simulink.Parameter(value);
p.DataType = datatype;
p.CoderInfo.StorageClass = storageClass;
end