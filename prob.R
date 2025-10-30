exp<-function(){
  same=0
  changed=0
  for(i in 1:200000){
    
  s<-sample(1:3,size=1,replace=TRUE,prob=c(1,1,1))
  if(s==1){
    r<-sample(c(s,3),size=1,replace=TRUE,prob=c(1,1))
  }
  if(s==2){
    r<-sample(c(s,3),size=1,replace=TRUE,prob=c(1,1))
  }
  
  if(s==3){
    f<-sample(1:2,size=1,replace=TRUE,prob=c(1,1))
    r<-sample(c(s,f),size=1,replace=TRUE,prob=c(1,1))
  }
  i=i+1
  if(r==3){
    if(s==r){
      same=same+1
    }
    else{
      changed=changed+1
    }
  }
  else{
    if(s==3){
      same=same+1
    }
    else{
      changed=changed+1
    }
  }
  
  }
  
  
  print(same/(same+changed))
  print(changed/(same+changed))
  same+changed
  
}
exp()

