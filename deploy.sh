#!/bin/bash
# Angooti Booking System - Deployment Scripts

echo "🎯 Angooti Booking System - Deployment Helper"
echo "=============================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if Node.js is installed
check_node() {
    if command -v node &> /dev/null; then
        echo -e "${GREEN}✓ Node.js installed${NC}"
        node --version
    else
        echo -e "${RED}✗ Node.js not found${NC}"
        echo "Install from: https://nodejs.org/"
        exit 1
    fi
}

# Install dependencies
install_deps() {
    echo -e "\n${BLUE}Installing dependencies...${NC}"
    npm install
    echo -e "${GREEN}✓ Dependencies installed${NC}"
}

# Run locally
run_local() {
    echo -e "\n${BLUE}Starting local server...${NC}"
    echo "Frontend: http://localhost:8000"
    echo "Backend: http://localhost:3000"
    echo ""
    
    # Terminal 1: Start backend
    npm start &
    BACKEND_PID=$!
    
    # Terminal 2: Start frontend
    python -m http.server 8000 &
    FRONTEND_PID=$!
    
    echo -e "${GREEN}✓ Both servers running${NC}"
    echo "Press Ctrl+C to stop"
    
    wait
}

# Deploy to Vercel
deploy_vercel() {
    echo -e "\n${BLUE}Deploying to Vercel...${NC}"
    
    if ! command -v vercel &> /dev/null; then
        echo "Installing Vercel CLI..."
        npm install -g vercel
    fi
    
    vercel
    echo -e "${GREEN}✓ Deployed to Vercel${NC}"
}

# Deploy to Railway
deploy_railway() {
    echo -e "\n${BLUE}Deploying to Railway...${NC}"
    echo ""
    echo "Steps:"
    echo "1. Go to https://railway.app"
    echo "2. Click 'New Project'"
    echo "3. Select 'Deploy from GitHub'"
    echo "4. Add environment variables:"
    echo "   - RAZORPAY_KEY_ID"
    echo "   - RAZORPAY_KEY_SECRET"
    echo "5. Deploy!"
    echo ""
    echo -e "${GREEN}Follow the prompts in Railway dashboard${NC}"
}

# Create .env file
create_env() {
    echo -e "\n${BLUE}Creating .env file...${NC}"
    
    if [ -f ".env" ]; then
        echo -e "${RED}⚠ .env already exists${NC}"
        return
    fi
    
    cat > .env << EOF
# Server
PORT=3000
NODE_ENV=development

# Razorpay
RAZORPAY_KEY_ID=rzp_test_XXXXXXXXXXXXXXXX
RAZORPAY_KEY_SECRET=XXXXXXXXXXXXXXXX

# Database (optional)
MONGODB_URI=mongodb+srv://user:password@cluster.mongodb.net/angooti

# Email (optional)
GMAIL_USER=your@gmail.com
GMAIL_PASSWORD=your_app_password
EOF
    
    echo -e "${GREEN}✓ .env file created${NC}"
    echo "⚠️  Update with your Razorpay keys!"
}

# Test locally
test_local() {
    echo -e "\n${BLUE}Testing local setup...${NC}"
    
    # Check if port 3000 is available
    if lsof -i :3000 > /dev/null 2>&1; then
        echo -e "${RED}✗ Port 3000 already in use${NC}"
        return 1
    fi
    
    # Check if port 8000 is available
    if lsof -i :8000 > /dev/null 2>&1; then
        echo -e "${RED}✗ Port 8000 already in use${NC}"
        return 1
    fi
    
    echo -e "${GREEN}✓ Ports available${NC}"
    echo ""
    echo "Ready to run: npm start (backend) and python -m http.server 8000 (frontend)"
}

# Display menu
show_menu() {
    echo ""
    echo "Select an option:"
    echo "1. Check Node.js"
    echo "2. Install dependencies"
    echo "3. Create .env file"
    echo "4. Test local setup"
    echo "5. Run locally"
    echo "6. Deploy to Vercel"
    echo "7. Deploy to Railway"
    echo "8. View documentation"
    echo "9. Exit"
    echo ""
    read -p "Enter choice (1-9): " choice
    
    case $choice in
        1) check_node ;;
        2) install_deps ;;
        3) create_env ;;
        4) test_local ;;
        5) run_local ;;
        6) deploy_vercel ;;
        7) deploy_railway ;;
        8) 
            echo ""
            echo "📖 Documentation files:"
            echo "  - QUICK_START.md: Deploy in 5 minutes"
            echo "  - HOSTING_GUIDE.md: All hosting options"
            echo "  - BACKEND_SETUP.md: Backend configuration"
            echo "  - PROJECT_SUMMARY.md: Project overview"
            ;;
        9) 
            echo "Goodbye! 👋"
            exit 0
            ;;
        *) 
            echo -e "${RED}Invalid choice${NC}"
            ;;
    esac
    
    show_menu
}

# Main
check_node
show_menu
