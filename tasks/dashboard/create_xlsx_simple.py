#!/usr/bin/env python3
"""
Simple Excel Generator without external dependencies
Uses only Python standard library (csv, zipfile, xml)
Creates Mock_Data01.xlsx from CSV files
"""

import csv
import os
import zipfile
from xml.etree.ElementTree import Element, SubElement, tostring
from datetime import datetime

CSV_DIR = "/Users/vijaysingh/Documents/work/ewego/tasks/dashboard/mock_data_csv"
OUTPUT_FILE = "/Users/vijaysingh/Documents/work/ewego/tasks/dashboard/Mock_Data01.xlsx"

def create_minimal_xlsx():
    """Create a minimal XLSX file structure"""
    
    print("🚀 Creating Mock_Data01.xlsx using standard library...")
    print("=" * 60)
    
    # XLSX is a ZIP file with XML files
    # Create a temporary directory structure
    import tempfile
    import shutil
    
    temp_dir = tempfile.mkdtemp()
    
    try:
        # Create directory structure
        os.makedirs(os.path.join(temp_dir, "_rels"))
        os.makedirs(os.path.join(temp_dir, "docProps"))
        os.makedirs(os.path.join(temp_dir, "xl", "_rels"), exist_ok=True)
        os.makedirs(os.path.join(temp_dir, "xl", "worksheets"))
        
        # [Content_Types].xml
        with open(os.path.join(temp_dir, "[Content_Types].xml"), "w") as f:
            f.write('''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
    <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
    <Default Extension="xml" ContentType="application/xml"/>
    <Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>
    <Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
    <Override PartName="/xl/worksheets/sheet2.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
    <Override PartName="/xl/worksheets/sheet3.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
    <Override PartName="/xl/worksheets/sheet4.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
    <Override PartName="/xl/worksheets/sheet5.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
    <Override PartName="/xl/worksheets/sheet6.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
    <Override PartName="/xl/worksheets/sheet7.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
    <Override PartName="/xl/worksheets/sheet8.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>
    <Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>
    <Override PartName="/docProps/app.xml" ContentType="application/vnd.openxmlformats-officedocument.extended-properties+xml"/>
</Types>''')
        
        # _rels/.rels
        with open(os.path.join(temp_dir, "_rels", ".rels"), "w") as f:
            f.write('''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
    <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>
    <Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>
    <Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/extended-properties" Target="docProps/app.xml"/>
</Relationships>''')
        
        # docProps/core.xml
        with open(os.path.join(temp_dir, "docProps", "core.xml"), "w") as f:
            f.write(f'''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:dcterms="http://purl.org/dc/terms/" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
    <dc:creator>Mock Data Generator</dc:creator>
    <cp:lastModifiedBy>Mock Data Generator</cp:lastModifiedBy>
    <dcterms:created xsi:type="dcterms:W3CDTF">{datetime.now().isoformat()}</dcterms:created>
    <dcterms:modified xsi:type="dcterms:W3CDTF">{datetime.now().isoformat()}</dcterms:modified>
</cp:coreProperties>''')
        
        # docProps/app.xml
        with open(os.path.join(temp_dir, "docProps", "app.xml"), "w") as f:
            f.write('''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Properties xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties">
    <Application>Mock Data Generator</Application>
    <DocSecurity>0</DocSecurity>
    <ScaleCrop>false</ScaleCrop>
    <Company></Company>
    <LinksUpToDate>false</LinksUpToDate>
    <SharedDoc>false</SharedDoc>
    <HyperlinksChanged>false</HyperlinksChanged>
    <AppVersion>1.0</AppVersion>
</Properties>''')
        
        # Read CSV files and create worksheets
        sheets = [
            ("Locations", "sheet1.xml"),
            ("Employees", "sheet2.xml"),
            ("Clients", "sheet3.xml"),
            ("Vendors", "sheet4.xml"),
            ("Vehicles", "sheet5.xml"),
            ("Deployments", "sheet6.xml"),
            ("Attendance", "sheet7.xml"),
            ("Reimbursements", "sheet8.xml")
        ]
        
        for sheet_name, filename in sheets:
            csv_file = os.path.join(CSV_DIR, f"{sheet_name}.csv")
            if os.path.exists(csv_file):
                create_worksheet(temp_dir, filename, csv_file, sheet_name)
                print(f"✅ {sheet_name} sheet created")
        
        # xl/workbook.xml
        with open(os.path.join(temp_dir, "xl", "workbook.xml"), "w") as f:
            f.write('''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
    <sheets>
        <sheet name="Locations" sheetId="1" r:id="rId1"/>
        <sheet name="Employees" sheetId="2" r:id="rId2"/>
        <sheet name="Clients" sheetId="3" r:id="rId3"/>
        <sheet name="Vendors" sheetId="4" r:id="rId4"/>
        <sheet name="Vehicles" sheetId="5" r:id="rId5"/>
        <sheet name="Deployments" sheetId="6" r:id="rId6"/>
        <sheet name="Attendance" sheetId="7" r:id="rId7"/>
        <sheet name="Reimbursements" sheetId="8" r:id="rId8"/>
    </sheets>
</workbook>''')
        
        # xl/_rels/workbook.xml.rels
        with open(os.path.join(temp_dir, "xl", "_rels", "workbook.xml.rels"), "w") as f:
            f.write('''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
    <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>
    <Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet2.xml"/>
    <Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet3.xml"/>
    <Relationship Id="rId4" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet4.xml"/>
    <Relationship Id="rId5" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet5.xml"/>
    <Relationship Id="rId6" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet6.xml"/>
    <Relationship Id="rId7" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet7.xml"/>
    <Relationship Id="rId8" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet8.xml"/>
</Relationships>''')
        
        # Create ZIP file (XLSX)
        with zipfile.ZipFile(OUTPUT_FILE, 'w', zipfile.ZIP_DEFLATED) as zipf:
            for root, dirs, files in os.walk(temp_dir):
                for file in files:
                    file_path = os.path.join(root, file)
                    arcname = os.path.relpath(file_path, temp_dir)
                    zipf.write(file_path, arcname)
        
        print("\n" + "=" * 60)
        print(f"✅ Mock_Data01.xlsx created successfully!")
        print(f"📁 Location: {OUTPUT_FILE}")
        print("=" * 60)
        
    finally:
        # Clean up temp directory
        shutil.rmtree(temp_dir)


def create_worksheet(temp_dir, filename, csv_file, sheet_name):
    """Create a worksheet XML from CSV data"""
    
    with open(csv_file, 'r') as f:
        reader = csv.reader(f)
        rows = list(reader)
    
    # Start worksheet XML
    xml_content = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
    <sheetData>'''
    
    for row_idx, row in enumerate(rows, 1):
        xml_content += f'\n        <row r="{row_idx}">'
        for col_idx, cell in enumerate(row):
            col_letter = get_column_letter(col_idx + 1)
            cell_ref = f"{col_letter}{row_idx}"
            
            # Escape XML special characters
            cell_value = str(cell).replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;').replace('"', '&quot;')
            
            # Determine if number or string
            if row_idx > 1 and cell and cell.replace('.', '', 1).replace('-', '', 1).isdigit():
                xml_content += f'\n            <c r="{cell_ref}"><v>{cell_value}</v></c>'
            else:
                xml_content += f'\n            <c r="{cell_ref}" t="inlineStr"><is><t>{cell_value}</t></is></c>'
        
        xml_content += '\n        </row>'
    
    xml_content += '''
    </sheetData>
</worksheet>'''
    
    with open(os.path.join(temp_dir, "xl", "worksheets", filename), "w") as f:
        f.write(xml_content)


def get_column_letter(col_num):
    """Convert column number to Excel column letter"""
    string = ""
    while col_num > 0:
        col_num, remainder = divmod(col_num - 1, 26)
        string = chr(65 + remainder) + string
    return string


if __name__ == "__main__":
    create_minimal_xlsx()
