import streamlit as st
import time

st.set_page_config(
    page_title="CyberRisk — Vulnerability Management System",
    page_icon="🛡️",
    layout="wide",
    initial_sidebar_state="collapsed"
)

from frontend.styles import inject_cyberrisk_css
from frontend.components import render_top_navbar
from frontend.notifications import render_top_notifications, notify_success, notify_error, notify_info, notify_warning
from frontend.pages.dashboard import render_dashboard_page
from frontend.pages.assets import render_assets_page
from frontend.pages.vulnerabilities import render_vulnerabilities_page
from frontend.pages.ai_recommendations import render_ai_recommendations_page
from frontend.pages.reports import render_reports_page
from frontend.pages.settings import render_settings_page
from frontend.pages.support import render_support_page
from frontend.pages.profile import render_profile_page
from frontend.pages.auth import render_organization_auth_screen

from backend.database import query_one
from backend.security import verify_password, create_access_token

# Inject CSS (Sidebar completely hidden, reference top pill navbar active)
inject_cyberrisk_css()

# Session State Initialization
if "user" not in st.session_state:
    st.session_state.user = None
if "token" not in st.session_state:
    st.session_state.token = None

is_authenticated = bool(st.session_state.get("user"))

if not is_authenticated:
    # When unauthenticated: strictly enforce Sign in page, hide navigation menu completely
    st.session_state.current_page = "Sign in"
    # Render Global Notification Area for any authentication notices/errors
    render_top_notifications()
    # Display ONLY the clean organization authentication interface
    render_organization_auth_screen()
else:
    # Ensure current page is valid for authenticated sessions
    if st.session_state.get("current_page") in [None, "Sign in"]:
        st.session_state.current_page = "Dashboard"

    # Render Horizontal Pill Navbar (Primary Panels + Authenticated Profile context)
    render_top_navbar()

    # Render Global Notification Area (Directly below top header bar)
    render_top_notifications()

    # Page Routing for Authenticated Users
    page = st.session_state.current_page

    if page == "Dashboard":
        render_dashboard_page()
    elif page in ["Asset Management", "Assets"]:
        render_assets_page()
    elif page in ["Vulnerability Management", "Vulnerability Findings", "Scan Center", "Vulnerability Scan", "Continuous Scanning", "Continuous Scan", "Risk & Prioritization", "Remediation & Verification", "Intelligence & ML"]:
        if page in ["Scan Center", "Vulnerability Scan"]:
            st.session_state.vuln_active_tab = "Security Scan Center"
            st.session_state.vuln_subtabs_pills = "Security Scan Center"
        elif page in ["Continuous Scanning", "Continuous Scan"]:
            st.session_state.vuln_active_tab = "Continuous Scanning"
            st.session_state.vuln_subtabs_pills = "Continuous Scanning"
        elif page in ["Vulnerability Management", "Vulnerability Findings"] and "vuln_active_tab" not in st.session_state:
            st.session_state.vuln_active_tab = "Findings Directory"
            st.session_state.vuln_subtabs_pills = "Findings Directory"
        render_vulnerabilities_page()
    elif page in ["AI Recommendation", "AI Recommendations"]:
        render_ai_recommendations_page()
    elif page == "Reports":
        render_reports_page()
    elif page in ["Settings", "Settings & Audit"]:
        render_settings_page()
    elif page in ["Support", "Help", "Support Center"]:
        render_support_page()
    elif page in ["My Profile", "Profile", "Operator Profile"]:
        render_profile_page()
    else:
        render_dashboard_page()
