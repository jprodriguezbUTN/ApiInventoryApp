export const allowRoles = (...roles) => {
  return (req, res, next) => {
    if (!req.user || !roles.includes(req.user.role)) {

      return res.status(403).json({ error: 'No tiene permisos para esta acción' });
    }
    next();
  };
};
