This is the usual workflow for MVE contributions:

1. Fork the repository on GitHub and clone it: `git clone git@github.com:you/mve`
2. Choose a base branch for your work: `git checkout sfm`
3. Create a new branch for your work: `git checkout -b sfm-ransac`
4. Think and implement, keep [[The MVE Coding Style]] in mind. Format commit messages like this: `SFM: Implemented RANSAC homography`.
5. Pull your base branch: `git checkout sfm && git pull https://github.com/simonfuhrmann/mve sfm`
6. Rebase your work branch: `git checkout sfm-ransac && git rebase -i sfm`
   * Reorder commits to keep the changelog readable.
   * Combine commits by changing `pick` to `squash` in the first column.
   * Change commit messages with `reword`.
7. Push the work branch to your repository: `git push origin sfm-ransac:sfm-ransac` (`local:remote` names can be different from each other if you want)
8. Open GitHub and send a pull request.