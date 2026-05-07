#!/bin/bash

# ClusterForge GitHub Project Setup Script for Codespaces
# This script will automatically create all epics and tasks for ClusterForge
# Run: bash setup-clusterforge-issues.sh

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Repository configuration
REPO="anandku87/clusterforge-platform"

echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}🚀 Starting ClusterForge Project Setup${NC}"
echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${BLUE}Repository: $REPO${NC}"
echo ""

# Check if GitHub CLI is installed
echo -e "${YELLOW}📋 Checking GitHub CLI installation...${NC}"
if ! command -v gh &> /dev/null; then
    echo -e "${RED}❌ GitHub CLI not found!${NC}"
    echo -e "${YELLOW}Please install from: https://cli.github.com/${NC}"
    exit 1
fi

VERSION=$(gh --version)
echo -e "${GREEN}✅ GitHub CLI found: $VERSION${NC}"
echo ""

# Check authentication
echo -e "${YELLOW}🔐 Checking GitHub authentication...${NC}"
if ! gh auth status &> /dev/null; then
    echo -e "${RED}❌ Not authenticated with GitHub!${NC}"
    echo -e "${YELLOW}Run: gh auth login${NC}"
    exit 1
fi
echo -e "${GREEN}✅ GitHub authentication verified${NC}"
echo ""

# ============================================================================
# STEP 1: Create Labels
# ============================================================================

echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${YELLOW}STEP 1: Creating Labels${NC}"
echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
echo ""

create_label() {
    local name=$1
    local desc=$2
    local color=$3
    
    if gh label create "$name" --description "$desc" --color "$color" --repo "$REPO" 2>/dev/null; then
        echo -e "${GREEN}  ✅ $name${NC}"
    else
        echo -e "${YELLOW}  ⚠️  $name (may already exist)${NC}"
    fi
}

# Phase Labels
echo -e "${BLUE}Creating Phase Labels...${NC}"
create_label "phase-1-setup" "Phase 1: Project Setup" "0052CC"
create_label "phase-2-frontend" "Phase 2: Frontend Development" "0075CA"
create_label "phase-3-backend" "Phase 3: Backend API" "0063F7"
create_label "phase-4-persistence" "Phase 4: Cluster Persistence" "005AED"
create_label "phase-5-opentofu" "Phase 5: OpenTofu Integration" "0052E3"
create_label "phase-6-gcp" "Phase 6: GCP Integration" "0047D6"
create_label "phase-7-auth" "Phase 7: Authentication & Multi-tenancy" "003FCC"
create_label "phase-8-addons" "Phase 8: Add-ons (ArgoCD, Monitoring, Security)" "0037C2"
create_label "phase-9-finops" "Phase 9: FinOps (Pricing & Cost)" "002FB8"
create_label "phase-10-multicloud" "Phase 10: Multi-cloud Support" "0027AE"

# Type Labels
echo ""
echo -e "${BLUE}Creating Type Labels...${NC}"
create_label "epic" "Epic issue" "3E8F96"
create_label "task" "Individual task" "4A9BAE"
create_label "frontend" "Frontend work" "D4AF37"
create_label "backend" "Backend work" "C9B738"
create_label "devops" "DevOps/Infrastructure" "BF9F3A"
create_label "infrastructure" "Infrastructure setup" "B5953C"

# Priority Labels
echo ""
echo -e "${BLUE}Creating Priority Labels...${NC}"
create_label "P0-critical" "Critical, blocks others" "FF0000"
create_label "P1-high" "High priority, important" "FF6600"
create_label "P2-medium" "Medium priority, normal" "FFCC00"
create_label "P3-low" "Low priority, nice-to-have" "99CC00"

# Status Labels
echo ""
echo -e "${BLUE}Creating Status Labels...${NC}"
create_label "documentation" "Documentation task" "6B5B95"
create_label "bug" "Bug fix" "FF1744"
create_label "feature" "New feature" "00C853"
create_label "improvement" "Code improvement" "00ACC1"
create_label "technical-debt" "Technical debt" "D32F2F"

echo ""
echo -e "${GREEN}✅ All labels created successfully!${NC}"
echo ""

# ============================================================================
# STEP 2: Create Epics and Tasks
# ============================================================================

echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${YELLOW}STEP 2: Creating Epics and Tasks${NC}"
echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
echo ""

# Phase 1 Epic
echo -e "${BLUE}Creating PHASE 1 Epic (Project Setup)...${NC}"
gh issue create \
  --title "[EPIC] Phase 1 - Project Setup" \
  --body "## Overview
ClusterForge project infrastructure and setup phase.

## Objectives
- Repository initialization and structure
- CI/CD pipeline setup
- Development environment configuration
- Documentation framework

## Acceptance Criteria
- [x] Repository initialized
- [x] CI/CD pipeline configured
- [x] Development environment ready
- [x] Documentation framework in place

## Status
✅ COMPLETED" \
  --label "epic,phase-1-setup,P0-critical" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 1 Epic Created${NC}"
echo ""

# Phase 2 Epic
echo -e "${BLUE}Creating PHASE 2 Epic (Frontend Development)...${NC}"
gh issue create \
  --title "[EPIC] Phase 2 - Frontend Development" \
  --body "## Overview
ClusterForge Web UI & Dashboard Development

## Objectives
- Create responsive dashboard UI
- Implement cluster management interface
- Build monitoring dashboard
- Setup API integration layer

## Acceptance Criteria
- [ ] Dashboard framework complete
- [ ] Cluster CRUD UI implemented
- [ ] Monitoring visualizations working
- [ ] API client library ready
- [ ] Mobile responsive design implemented
- [ ] Component library established
- [ ] All UI tests passing (>80% coverage)
- [ ] Accessibility (WCAG 2.1 AA) compliant

## Technology Stack
- React 18+
- TypeScript
- Tailwind CSS / Material-UI
- Redux / Zustand (state management)
- React Query (API caching)
- Vitest / Jest (testing)

## Timeline
Started: 2026-04-01
Target: 2026-06-30" \
  --label "epic,phase-2-frontend,P0-critical" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 2 Epic Created${NC}"
echo ""

# Phase 2 Tasks
echo -e "${BLUE}Creating Phase 2 Tasks...${NC}"

# Task 2.1
gh issue create \
  --title "[TASK] Phase 2.1 - Responsive Dashboard Layout" \
  --body "## Description
Create main dashboard UI framework with responsive layout that works on desktop, tablet, and mobile devices.

## Acceptance Criteria
- [ ] Dashboard layout created and responsive
- [ ] Navigation sidebar implemented
- [ ] Top navigation bar with user menu
- [ ] Main content area with grid layout
- [ ] Mobile hamburger menu working
- [ ] Breakpoints tested (mobile: 320px, tablet: 768px, desktop: 1024px)
- [ ] Component storybook updated

## Technical Details
- Component: DashboardLayout.tsx
- Use Tailwind CSS responsive utilities
- Mobile-first approach
- Implement within src/components/layouts/

## Testing Requirements
- Unit tests for responsive behavior
- Manual testing on multiple devices
- Storybook stories for different viewport sizes

## Estimate: 3-4 days" \
  --label "task,phase-2-frontend,frontend,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}  ✅ Task 2.1: Responsive Dashboard Layout${NC}"

# Task 2.2
gh issue create \
  --title "[TASK] Phase 2.2 - Cluster Management UI" \
  --body "## Description
Implement UI components for cluster creation, listing, updating, and deletion operations.

## Acceptance Criteria
- [ ] Cluster list view with pagination implemented
- [ ] Cluster detail page created
- [ ] Create cluster wizard form completed
- [ ] Edit cluster modal working
- [ ] Delete cluster confirmation dialog implemented
- [ ] Real-time cluster status display
- [ ] Search and filter functionality working
- [ ] Actions dropdown menu for bulk operations

## Technical Details
- Components: ClusterList.tsx, ClusterDetail.tsx, CreateClusterWizard.tsx
- Use React Hook Form for validation
- Implement within src/components/clusters/

## Testing Requirements
- Form validation tests
- Integration tests with mock API
- UI state management tests
- 80%+ code coverage

## Estimate: 5-6 days" \
  --label "task,phase-2-frontend,frontend,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}  ✅ Task 2.2: Cluster Management UI${NC}"

# Task 2.3
gh issue create \
  --title "[TASK] Phase 2.3 - Monitoring Dashboard" \
  --body "## Description
Build real-time cluster monitoring dashboard with metrics visualization and alerts.

## Acceptance Criteria
- [ ] CPU usage chart implemented
- [ ] Memory usage chart implemented
- [ ] Disk usage visualization completed
- [ ] Network traffic chart working
- [ ] Real-time data updates every 5 seconds
- [ ] Time range selector (1h, 6h, 24h, 7d)
- [ ] Metric export to CSV working
- [ ] Legend and tooltip information displayed

## Technical Details
- Use Chart.js or Recharts for visualization
- WebSocket for real-time updates
- Components in src/components/monitoring/
- Responsive grid layout

## Testing Requirements
- Chart rendering tests
- Data update interval tests
- Export functionality tests
- Performance benchmarks

## Estimate: 4-5 days" \
  --label "task,phase-2-frontend,frontend,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}  ✅ Task 2.3: Monitoring Dashboard${NC}"

# Task 2.4
gh issue create \
  --title "[TASK] Phase 2.4 - User Settings Page" \
  --body "## Description
Create user profile and preferences management page with account settings and preferences.

## Acceptance Criteria
- [ ] User profile section with edit capability
- [ ] Password change form implemented
- [ ] API key management page created
- [ ] Notification preferences configured
- [ ] Theme selection (light/dark mode)
- [ ] Language preference selector
- [ ] Session management (view active sessions)
- [ ] Account deletion option

## Technical Details
- Components: UserSettings.tsx, ProfileForm.tsx, APIKeyManager.tsx
- Use Context API or Redux for user state
- Implement within src/components/settings/

## Testing Requirements
- Form validation tests
- Session management tests
- Account deletion confirmation tests

## Estimate: 3-4 days" \
  --label "task,phase-2-frontend,frontend,P2-medium" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}  ✅ Task 2.4: User Settings Page${NC}"

# Task 2.5
gh issue create \
  --title "[TASK] Phase 2.5 - API Integration Layer" \
  --body "## Description
Setup frontend API client layer for communication with backend services with error handling and retry logic.

## Acceptance Criteria
- [ ] API client initialized with axios/fetch
- [ ] Request/response interceptors implemented
- [ ] Error handling and retry logic working
- [ ] API base configuration setup
- [ ] Authentication token management
- [ ] API hook utilities created (useApi, useFetch)
- [ ] Response caching implemented
- [ ] API documentation updated

## Technical Details
- Create services/ directory
- Use React Query for caching
- Implement exponential backoff retry
- Support for API versioning
- TypeScript interfaces for all endpoints

## Testing Requirements
- Mock API tests
- Error scenario tests
- Retry mechanism tests
- Authentication flow tests

## Estimate: 4-5 days" \
  --label "task,phase-2-frontend,frontend,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}  ✅ Task 2.5: API Integration Layer${NC}"

# Task 2.6
gh issue create \
  --title "[TASK] Phase 2.6 - UI Component Library" \
  --body "## Description
Build reusable React component library for consistent UI across the application.

## Acceptance Criteria
- [ ] Button component with variants created
- [ ] Card component implemented
- [ ] Form input components (text, select, checkbox, radio)
- [ ] Modal/Dialog component working
- [ ] Dropdown/Menu component created
- [ ] Toast/Notification component implemented
- [ ] Spinner/Skeleton loader components
- [ ] Storybook documentation complete

## Technical Details
- Components in src/components/ui/
- Use TypeScript for prop types
- Implement with Tailwind CSS
- Export all components from index.ts

## Testing Requirements
- Component snapshot tests
- Visual regression tests
- Prop validation tests
- Accessibility tests

## Estimate: 5-6 days" \
  --label "task,phase-2-frontend,frontend,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}  ✅ Task 2.6: UI Component Library${NC}"

# Task 2.7
gh issue create \
  --title "[TASK] Phase 2.7 - Dark Mode Support" \
  --body "## Description
Implement dark mode theme switching across the entire application with user preference persistence.

## Acceptance Criteria
- [ ] Dark theme CSS variables defined
- [ ] Theme toggle button in navbar
- [ ] User preference saved to localStorage
- [ ] System preference detection (prefers-color-scheme)
- [ ] All pages styled for dark mode
- [ ] Images/logos have dark mode variants
- [ ] No hard-coded colors in components
- [ ] Smooth transition between themes

## Technical Details
- Use Tailwind dark mode utility
- Create theme context provider
- CSS custom properties for colors
- Support prefers-color-scheme media query

## Testing Requirements
- Theme persistence tests
- Visual regression tests for both themes
- System preference detection tests

## Estimate: 3-4 days" \
  --label "task,phase-2-frontend,frontend,P2-medium" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}  ✅ Task 2.7: Dark Mode Support${NC}"

# Task 2.8
gh issue create \
  --title "[TASK] Phase 2.8 - Mobile Responsiveness" \
  --body "## Description
Ensure all pages and components are fully responsive and provide optimal experience on mobile devices.

## Acceptance Criteria
- [ ] All pages tested on mobile devices
- [ ] Touch-friendly button sizes (min 48x48px)
- [ ] Mobile navigation menu implemented
- [ ] Tables converted to cards on mobile
- [ ] Forms optimized for mobile input
- [ ] Images properly scaled for mobile
- [ ] No horizontal scrolling on mobile
- [ ] Performance optimized for mobile networks

## Technical Details
- Mobile breakpoint: 320px - 767px
- Tablet breakpoint: 768px - 1023px
- Desktop breakpoint: 1024px+
- Use CSS media queries

## Testing Requirements
- Mobile device testing
- Chrome DevTools responsive testing
- Touch interaction tests
- Performance testing on 4G/5G

## Estimate: 4-5 days" \
  --label "task,phase-2-frontend,frontend,P2-medium" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}  ✅ Task 2.8: Mobile Responsiveness${NC}"

echo ""
echo -e "${BLUE}Creating Remaining Phase Epics...${NC}"
echo ""

# Phase 3 Epic
gh issue create \
  --title "[EPIC] Phase 3 - Backend API" \
  --body "## Overview
ClusterForge Core REST API and microservices

## Objectives
- Setup REST API server
- Implement cluster management endpoints
- Setup authentication and authorization
- Implement logging and monitoring

## Acceptance Criteria
- [ ] API server running and responding
- [ ] All CRUD endpoints for clusters working
- [ ] Authentication implemented
- [ ] Rate limiting active
- [ ] Logging configured
- [ ] API documentation complete
- [ ] 80%+ test coverage" \
  --label "epic,phase-3-backend,backend,P0-critical" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 3 Epic: Backend API${NC}"

# Phase 4 Epic
gh issue create \
  --title "[EPIC] Phase 4 - Cluster Persistence" \
  --body "## Overview
Data persistence and state management for ClusterForge

## Objectives
- Setup database infrastructure
- Implement backup and recovery
- Setup caching layer
- Data migration tools

## Acceptance Criteria
- [ ] Database schema designed
- [ ] Database deployed and tested
- [ ] Backup procedure documented
- [ ] Recovery tested
- [ ] Cache layer implemented
- [ ] Migration tools created" \
  --label "epic,phase-4-persistence,backend,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 4 Epic: Cluster Persistence${NC}"

# Phase 5 Epic
gh issue create \
  --title "[EPIC] Phase 5 - OpenTofu Integration" \
  --body "## Overview
Infrastructure as Code with OpenTofu

## Objectives
- Setup OpenTofu modules
- Create Kubernetes manifests
- Module testing framework
- Template library

## Acceptance Criteria
- [ ] Module structure created
- [ ] K8s manifests working
- [ ] Tests passing
- [ ] Documentation complete
- [ ] Template library created" \
  --label "epic,phase-5-opentofu,devops,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 5 Epic: OpenTofu Integration${NC}"

# Phase 6 Epic
gh issue create \
  --title "[EPIC] Phase 6 - GCP Integration" \
  --body "## Overview
Google Cloud Platform Integration

## Objectives
- GKE provisioning
- Cloud Storage integration
- Monitoring integration
- Cost analysis

## Acceptance Criteria
- [ ] GKE clusters deployable
- [ ] Storage working
- [ ] Monitoring integrated
- [ ] Cost tracking implemented" \
  --label "epic,phase-6-gcp,devops,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 6 Epic: GCP Integration${NC}"

# Phase 7 Epic
gh issue create \
  --title "[EPIC] Phase 7 - Authentication & Multi-tenancy" \
  --body "## Overview
User authentication and multi-organization support

## Objectives
- User auth system
- OAuth integration
- RBAC implementation
- Multi-tenancy architecture

## Acceptance Criteria
- [ ] Login/logout working
- [ ] OAuth2 integrated
- [ ] RBAC enforced
- [ ] Multi-tenancy isolated" \
  --label "epic,phase-7-auth,backend,P0-critical" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 7 Epic: Authentication & Multi-tenancy${NC}"

# Phase 8 Epic
gh issue create \
  --title "[EPIC] Phase 8 - Add-ons (ArgoCD, Monitoring, Security)" \
  --body "## Overview
Ecosystem and operational tools integration

## Objectives
- ArgoCD integration
- Prometheus/Grafana setup
- Security scanning
- Audit logging

## Acceptance Criteria
- [ ] ArgoCD integrated
- [ ] Monitoring dashboards working
- [ ] Security scanning active
- [ ] Audit logs collected" \
  --label "epic,phase-8-addons,devops,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 8 Epic: Add-ons (ArgoCD, Monitoring, Security)${NC}"

# Phase 9 Epic
gh issue create \
  --title "[EPIC] Phase 9 - FinOps (Pricing & Cost)" \
  --body "## Overview
Cost management and billing system

## Objectives
- Pricing model
- Usage metering
- Billing system
- Cost optimization

## Acceptance Criteria
- [ ] Pricing defined
- [ ] Usage tracked
- [ ] Billing working
- [ ] Cost dashboard active" \
  --label "epic,phase-9-finops,backend,P1-high" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 9 Epic: FinOps (Pricing & Cost)${NC}"

# Phase 10 Epic
gh issue create \
  --title "[EPIC] Phase 10 - Multi-cloud (AKS, OKE, EKS)" \
  --body "## Overview
Multi-cloud Kubernetes orchestration support

## Objectives
- AWS EKS integration
- Azure AKS integration
- Oracle OKE integration
- Unified multi-cloud dashboard

## Acceptance Criteria
- [ ] EKS provisioning working
- [ ] AKS provisioning working
- [ ] OKE provisioning working
- [ ] Multi-cloud dashboard complete" \
  --label "epic,phase-10-multicloud,devops,P2-medium" \
  --repo "$REPO" > /dev/null 2>&1

echo -e "${GREEN}✅ Phase 10 Epic: Multi-cloud (AKS, OKE, EKS)${NC}"

echo ""
echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✅ SUCCESS! All Epics and Tasks Created!${NC}"
echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${CYAN}📊 Summary:${NC}"
echo -e "  ${GREEN}•${NC} 26 Labels created"
echo -e "  ${GREEN}•${NC} 10 Epics created"
echo -e "  ${GREEN}•${NC} 8 Phase 2 Tasks created"
echo ""
echo -e "${YELLOW}🎯 Next Steps:${NC}"
echo -e "  ${CYAN}1. Go to: https://github.com/anandku87/clusterforge/issues${NC}"
echo -e "  ${CYAN}2. Verify all issues were created${NC}"
echo -e "  ${CYAN}3. Go to Projects tab${NC}"
echo -e "  ${CYAN}4. Create new Project board with columns:${NC}"
echo -e "     ${CYAN}• Backlog${NC}"
echo -e "     ${CYAN}• Todo${NC}"
echo -e "     ${CYAN}• In Progress${NC}"
echo -e "     ${CYAN}• Done${NC}"
echo -e "  ${CYAN}5. Add all issues to the project board${NC}"
echo ""
echo -e "${GREEN}✨ Setup Complete! Happy coding! 🚀${NC}"
echo ""

