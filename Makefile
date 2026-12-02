all: README.md

README.md:
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "This project is a Bash guessing game." >> README.md
	echo "" >> README.md
	echo "## Project Information" >> README.md
	echo "" >> README.md
	echo "- **Date and time:** $$(date)" >> README.md
	echo "- **Number of lines:** $$(wc -l < guessinggame.sh)" >> README.md

clean:
	rm -f README.md
