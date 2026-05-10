import { $ } from "bun"

try{
  for await(let line of $`podman ps -a --format "{{.ID}}"`.lines()){
    if(!line){
      await $`podman image prune -a -f`
      console.log("removed unused images and containers")
    }else {
      await $`podman rm ${line}`
    }
  }
  
}catch (err:any) {
    console.log(err)
  //console.log(err.stderr.toString())
}
