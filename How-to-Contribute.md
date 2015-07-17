This is the usual workflow for MVE contributions:

1. Fork the repository on GitHub: `git clone git@github.com:you/mve`
2. Create a new branch for your work: `git checkout -b sfm-ransac`
3. Keep your code and style consistent. 
4. Format commit messages like this: `SFM: Implemented RANSAC homography`.
5. Pull your base branch: `git checkout sfm && git pull https://github.com/simonfuhrmann/mve sfm`
6. Rebase your work branch: `git checkout sfm-ransac && git rebase -i sfm`
   * Reorder commits to keep the changelog readable.
   * Combine commits by changing `pick` to `squash` in the first column.
   * Change commit messages with `reword`.
7. Push the work branch to your repository: `git push origin sfm-ransac:sfm-ransac` (`local:remote` names can be different from each other)
8. Use GitHub to send a pull request.