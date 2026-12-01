export interface SocialProfile {
  id: 'instagram' | 'facebook' | 'tiktok';
  name: string;
  /** What the profile is called there. */
  handle: string;
  url: string;
}

/** Meili's profiles, in the order the site shows them. */
export const SOCIAL: readonly SocialProfile[] = [
  {
    id: 'instagram',
    name: 'Instagram',
    handle: '@petsdrawings_meili',
    url: 'https://www.instagram.com/petsdrawings_meili/',
  },
  {
    id: 'facebook',
    name: 'Facebook',
    handle: 'Pets Drawings by Meili',
    url: 'https://www.facebook.com/people/Pets-Drawings-by-Meili/100089998232163/',
  },
  {
    id: 'tiktok',
    name: 'TikTok',
    handle: '@petsdrawings_meili',
    url: 'https://www.tiktok.com/@petsdrawings_meili',
  },
];
