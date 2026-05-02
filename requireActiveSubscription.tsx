import type { ReactElement } from "react";
import { Navigate } from "react-router-dom";
import { useAuthStore } from "@/store/authStore";

interface RequireActiveSubscriptionProps {
  children: ReactElement;
}

export const requireActiveSubscription = async (companyId: string): Promise<boolean> => {
  const { user, subscriptionStatus, refreshUserProfile } = useAuthStore.getState();

  if (!user || user.companyId !== companyId) {
    return false;
  }

  if (!subscriptionStatus) {
    await refreshUserProfile(user.userId);
  }

  const latestStatus = useAuthStore.getState().subscriptionStatus;
  return latestStatus === "active" || latestStatus === "trialling";
};

export const RequireActiveSubscription = ({
  children
}: RequireActiveSubscriptionProps): ReactElement => {
  const { user, subscriptionStatus, isLoading } = useAuthStore();

  if (isLoading) {
    return <div className="p-6 text-sm text-brand-gold">Checking subscription...</div>;
  }
  if (!user) {
    return <Navigate to="/auth/login" replace />;
  }
  if (subscriptionStatus !== "active" && subscriptionStatus !== "trialling") {
    return <Navigate to="/billing" replace />;
  }
  return children;
};
