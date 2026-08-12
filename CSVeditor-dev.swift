import Foundation

func printCSV(csv: [[String]]) {
	for row in csv {
		print(row.joined(separator: ", "))
	}
}

func genCSV(csv: [[String]]) -> String {
	var q: String = ""
	for row in csv {
		q = q + row.joined(separator: ", ") + "\n"
	}

	return q
}

func handleCSV(y: Int, x: Int) {
	var CSV = Array(repeating: Array(repeating: "", count: x), count: y)
	var counter = CSV.count - 1
	while counter >= 0 {
		var counterTwo = CSV[counter].count - 1
		while counterTwo >= 0 {
			CSV[counter][counterTwo] = "nil"
			counterTwo -= 1
		}
		counter -= 1
	}
	printCSV(csv: CSV)
	print("CSV created!🎉")
	var open = true
	while open {
		print("commands(edit, exit, save): ")
		var command = readLine()
		switch command {
			case "exit":
				print("exiting...")
				open = false
				break
			case "edit":
				print("enter Y: ")
				if var YS = readLine(), var Y = Int(YS) {
					print("enter X: ")
					if var XS = readLine(), var X = Int(XS) {
						print("current value: \(CSV[Y][X]). enter new value: ")
						if var newValue = readLine() {
							CSV[Y][X] = newValue
						}
						print("new: \(CSV[Y][X]), completed!🎉")
					} else {
						print("error...💥")
					}
				} else {
					print("error...💥")
				}
				break
			case "save":
				print("Enter filename: ")
				if var fileName = readLine() {
					if var dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
						let fileURL = dir.appendingPathComponent(fileName + ".csv")
						do {
							try genCSV(csv: CSV).write(to: fileURL, atomically: false, encoding: .utf8)
						} catch {
							print("Error saving file")
						}
					}
				}
			default:
				print("unknown command 🤔")
				break
		}
		printCSV(csv: CSV)
	}
}

var running = true
print("Created by NekotheFox25🦊")
while running {
	print("Commands(create, exit): ")
	var command = readLine()
	switch command {
		case "exit":
			print("exiting...")
			running = false
			break
		case "create":
			print("Enter Y length: ")
			if var YS = readLine(), var Y = Int(YS) {
				print("Enter X length: ")
				if var XS = readLine(), var X = Int(XS) {
					handleCSV(y: Y, x: X)
				}
			} else {
				print("not a number")
			}
		default:
			print("unkown command!")
	}
}
