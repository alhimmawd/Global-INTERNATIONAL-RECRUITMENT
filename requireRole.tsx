import type { ReactElement } from "react";
import { Navigate } from "react-router-dom";
import { useAuthStore } from "@/store/authStore";
import type { UserRole } from "@/types/auth";

interface RequireRoleProps {
  allowedRoles: UserRole[];
  children: ReactElement;
}

export const requireRole = (role: UserRole, allowedRoles: UserRole[]): boolean =>
  allowedRoles.includes(role);

export const RequireRole = ({ allowedRoles, children }: RequireRoleProps): ReactElement => {
  const { user, isLoading } = useAuthStore();

  if (isLoading) {
    return <div className="p-6 text-sm text-brand-gold">Checking permissions...</div>;
  }
  if (!user) {
    return <Navigate to="/auth/login" replace />;
  }
  if (!allowedRoles.includes(user.role)) {
    return <Navigate to="/dashboard" replace />;
  }

  return children;
};

export const financeRoles: UserRole[] = ["accountant", "admin"];
