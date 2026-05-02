import { useEffect, useMemo } from "react";
import { useAuthStore } from "@/store/authStore";
import type { UserRole } from "@/types/auth";

const roleHomeRoute: Record<UserRole, string> = {
  super_admin: "/admin/agencies",
  admin: "/dashboard",
  staff: "/candidates/new",
  accountant: "/finance"
};

export const useAuth = () => {
  const {
    user,
    subscriptionStatus,
    isLoading,
    isInitialized,
    error,
    initialize,
    refreshUserProfile,
    signOut
  } = useAuthStore();

  useEffect(() => {
    if (!isInitialized) {
      void initialize();
    }
  }, [initialize, isInitialized]);

  const redirectPath = useMemo(() => {
    if (!user) {
      return "/auth/login";
    }
    if (subscriptionStatus !== "active" && subscriptionStatus !== "trialling") {
      return "/billing";
    }
    return roleHomeRoute[user.role];
  }, [subscriptionStatus, user]);

  return {
    user,
    subscriptionStatus,
    isLoading,
    isInitialized,
    error,
    redirectPath,
    refreshUserProfile,
    signOut
  };
};
