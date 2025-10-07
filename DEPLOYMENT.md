# Deploying to GitHub Container Registry (GHCR)

This guide will help you deploy your pharmaverse Docker image to GitHub Container Registry.

## Prerequisites

- GitHub account
- Git installed locally
- Docker installed locally

## Step-by-Step Deployment

### 1. Initialize Git Repository (if not already done)

```bash
cd /Users/maciejnasinski/Documents/docker_pharmaverse
git init
git add .
git commit -m "Initial commit: Pharmaverse Docker image"
```

### 2. Create GitHub Repository

1. Go to [GitHub](https://github.com/new)
2. Create a new repository named `docker_pharmaverse`
3. Choose public or private visibility
4. Don't initialize with README (we already have one)

### 3. Link Local Repository to GitHub

Replace `YOUR_GITHUB_USERNAME` with your actual GitHub username:

```bash
git remote add origin https://github.com/YOUR_GITHUB_USERNAME/docker_pharmaverse.git
git branch -M main
git push -u origin main
```

### 4. Automatic Build via GitHub Actions

Once you push to GitHub:
- The GitHub Action will automatically trigger
- It will build your Docker image
- Push it to GitHub Container Registry
- The image will be available at: `ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:latest`

### 5. Monitor the Build

1. Go to your repository on GitHub
2. Click on the "Actions" tab
3. Watch the workflow progress
4. Build typically takes 15-30 minutes due to package installation

### 6. Make Image Public (Optional)

By default, packages are private. To make it public:

1. Go to your GitHub profile
2. Click "Packages" tab
3. Select `docker_pharmaverse`
4. Go to "Package settings"
5. Scroll to "Danger Zone"
6. Click "Change visibility" → "Public"

## Using the Published Image

### Pull the Image

```bash
# For public images
docker pull ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:latest

# For private images (login first)
echo $GITHUB_TOKEN | docker login ghcr.io -u YOUR_GITHUB_USERNAME --password-stdin
docker pull ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:latest
```

### Run the Image

```bash
# Run RStudio Server
docker run -d -p 8787:8787 -e PASSWORD=mypassword ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:latest

# Run R interactively
docker run -it --rm ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:latest R
```

## Creating Personal Access Token (for private images)

If your image is private, create a Personal Access Token (PAT):

1. Go to GitHub Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token (classic)
3. Select scopes:
   - `read:packages` (to download)
   - `write:packages` (to publish)
4. Copy the token
5. Login to GHCR:

```bash
echo YOUR_TOKEN | docker login ghcr.io -u YOUR_GITHUB_USERNAME --password-stdin
```

## Versioning Your Images

The workflow automatically creates tags based on:
- **Branch pushes**: `main`, `develop`, etc.
- **Git tags**: Create version tags for releases

```bash
# Create a version tag
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0
```

This creates images tagged as:
- `ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:v1.0.0`
- `ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:1.0`
- `ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:1`
- `ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:latest`

## Manual Build and Push (Alternative)

If you prefer to push manually:

```bash
# Build locally
docker build -t ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:latest .

# Login to GHCR
echo $GITHUB_TOKEN | docker login ghcr.io -u YOUR_GITHUB_USERNAME --password-stdin

# Push
docker push ghcr.io/YOUR_GITHUB_USERNAME/docker_pharmaverse:latest
```

## Troubleshooting

### Build Fails
- Check the Actions tab for error logs
- Ensure Dockerfile syntax is correct
- Verify all package names are spelled correctly

### Permission Denied
- Ensure repository has Actions enabled
- Check package visibility settings
- Verify PAT has correct scopes

### Image Too Large
- Current size: ~4.6GB (expected for pharmaverse)
- GitHub allows up to 10GB per layer
- Consider using `.dockerignore` to exclude unnecessary files

## Benefits of GHCR

✅ **Free for public repositories**  
✅ **Integrated with GitHub Actions**  
✅ **Automatic versioning**  
✅ **Container scanning and security**  
✅ **Easy sharing with collaborators**  
✅ **Works with GitHub Packages ecosystem**

## Next Steps

1. Push code to GitHub
2. Wait for automatic build
3. Share image URL with team
4. Use in CI/CD pipelines
5. Create documentation for users

## Resources

- [GitHub Container Registry Documentation](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Docker Documentation](https://docs.docker.com/)
