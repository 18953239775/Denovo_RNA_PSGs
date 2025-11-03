import os
import glob

# Define species list
species_list = ['BYDJ', 'MZDJ', 'NPDJ']

# Scan all .fa files
fa_files = glob.glob('OG*.fa')

for fa_file in fa_files:
    print(f"Processing file: {fa_file}")  # Optional: print progress
   
    # Initialize: longest sequence, ID, and length for each species (initially empty)
    longest_seqs = {sp: ('', '', 0) for sp in species_list}
   
    with open(fa_file, 'r') as f:
        lines = f.readlines()
   
    i = 0
    while i < len(lines):
        line = lines[i].strip()
        if line.startswith('>'):
            # Extract header (remove > )
            header = line[1:]
           
            # Extract sequence
            seq = ''
            i += 1
            while i < len(lines) and not lines[i].strip().startswith('>'):
                seq += lines[i].strip()
                i += 1
           
            # Check the species the sequence belongs to
            for sp in species_list:
                if sp in header:
                    seq_length = len(seq)
                    if seq_length > longest_seqs[sp][2]:
                        longest_seqs[sp] = (header, seq, seq_length)
                        print(f" Updated {sp} longest sequence: {seq_length} aa (ID: {header})")  # Optional: print update
       
        i += 1
   
    # Generate output filename: output_<original_filename>.fa
    base_name = os.path.splitext(fa_file)[0]  # Remove .fa extension
    output_file = f"output1_{base_name}.fa"
   
    # Write to output file
    with open(output_file, 'w') as out:
        for sp, (header, seq, length) in longest_seqs.items():
            if seq:  # Only write if sequence exists
                out.write(f'>{header}\n{seq}\n')
                print(f" Wrote {sp} longest sequence (ID: {header}): {length} aa to {output_file}")
   
    print(f"Completed file: {output_file}\n")

print("All files processed!")