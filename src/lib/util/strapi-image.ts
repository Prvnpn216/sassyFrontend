/**
 * Helper function to get full Strapi image URL
 * @param imageUrl - The relative image URL from Strapi
 * @returns Full URL with Strapi base URL prepended
 */
export const getStrapiImageUrl = (imageUrl: string): string => {
  if (!imageUrl) return ''
  
  // If the URL already starts with http/https, return as is
  if (imageUrl.startsWith('http://') || imageUrl.startsWith('https://')) {
    return imageUrl
  }
  
  // Prepend the Strapi base URL
  return `${process.env.NEXT_PUBLIC_STRAPI_URL}${imageUrl}`
}
