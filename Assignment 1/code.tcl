
# checks wheter the input file is entered or not
if {$argc != 1} {
    exit 1
}
# holds the filename passesd in the code
set filename [lindex $argv 0]
#checks whether thst file exists
if {![file exists $filename]} {
    puts "file $filename does not exist ."
    exit 1
}



set fc [open $filename  r ]
set data [read $fc]
close $fc

# logical part
#creates a list of the data by spliting it from "\n"(newline)
set lines [split $data "\n"]
# numlines is the length of the list 
set numlines [llength $lines]
#checks whether the last line is empty if yes then reduces the nuline count by 1
if {[lindex $lines end] eq ""} {
    incr numlines -1
}


set wordcount 0
set charcount 0
set longestword ""
set shortestword "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" 

for { set idx 0 } { $idx < $numlines } { incr idx } {
    set currline [lindex $lines $idx]
    set words [split $currline " "]
    incr wordcount [llength $words]
    if { [lindex  $words end] eq "" } {
        incr wordcount -1
    }

    
    foreach word $words {
        if {$word ne "" && $word ne " " &&  [string length $word] > [string length $longestword]} {
            set longestword $word
        }
        
        if { $word ne "" && $word ne " " && [string length $shortestword] > [string length $word]} {
            set shortestword $word
        }
    }

    set numwords [llength $words]
    for { set idx1 0 } { $idx1 < $numwords } { incr idx1 } {
        set chars [split [lindex $words $idx1] "" ]
        foreach char $chars {
            if { $char ne " "} {
                incr charcount 1
            }
        }
    }

}

if { $longestword eq "" } {
    set shortestword ""
}

#prints the output
puts "Total Words :       $wordcount"
puts "Total Lines :       $numlines"
puts "Total Characters :  $charcount"
puts ""
puts "Longest Word : $longestword"
puts "Shortest Word : $shortestword"
puts ""
puts "Prepared by : Vardaan Aggarwal "
puts "Roll Number : 2024602 "


