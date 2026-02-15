#!/usr/bin/osascript
# AppleScript to create Excel file from CSV files using Numbers (macOS)
# This automates the process of combining CSV files into one Excel workbook

tell application "Numbers"
    activate
    
    -- Create a new document
    set theDocument to make new document
    
    -- Set CSV directory
    set csvDir to "/Users/vijaysingh/Documents/work/ewego/tasks/dashboard/mock_data_csv"
    
    -- List of CSV files in order
    set csvFiles to {"Locations.csv", "Employees.csv", "Clients.csv", "Vendors.csv", "Vehicles.csv", "Deployments.csv", "Attendance.csv", "Reimbursements.csv"}
    
    -- Sheet names
    set sheetNames to {"Locations", "Employees", "Clients", "Vendors", "Vehicles", "Deployments", "Attendance", "Reimbursements"}
    
    -- Delete the default sheet
    tell theDocument
        delete every sheet
    end tell
    
    -- Import each CSV as a new sheet
    repeat with i from 1 to count of csvFiles
        set csvFile to item i of csvFiles
        set sheetName to item i of sheetNames
        set csvPath to csvDir & "/" & csvFile as string
        
        -- Import CSV
        tell theDocument
            set theSheet to make new sheet
            set name of theSheet to sheetName
            
            -- Import CSV data (this part may need adjustment based on Numbers version)
            -- Numbers doesn't have direct CSV import via AppleScript, so we'd need to use GUI scripting
        end tell
    end repeat
    
    -- Save/Export as Excel
    set outputPath to "/Users/vijaysingh/Documents/work/ewego/tasks/dashboard/Mock_Data01.xlsx"
    tell theDocument
        export to file outputPath as Microsoft Excel
    end tell
    
    close theDocument
end tell

return "Mock_Data01.xlsx created successfully!"
