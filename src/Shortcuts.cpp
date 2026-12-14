/*
MIT License

Copyright (c) 2025 Alexandre GARCIN

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
*/

#include "windows/Shortcuts.h"

#include <utils/String.h>
#include <shlguid.h>
#include <shobjidl_core.h>
#include <winnt.h>
#include <memory>
#include <string>

namespace win32 {
HRESULT
CreateLink(std::string_view origin, std::string_view link, std::string_view description) {
   HRESULT                                            hres;
   std::unique_ptr<IShellLink, void (*)(IShellLink*)> psl{nullptr, [](IShellLink* ptr) constexpr {
                                                             ptr->Release();
                                                          }};

   // Get a pointer to the IShellLink interface. It is assumed that CoInitialize
   // has already been called.
   {
      IShellLink* ptr;
      hres = CoCreateInstance(
        CLSID_ShellLink, nullptr, CLSCTX_INPROC_SERVER, IID_IShellLink, (LPVOID*)&ptr
      );
      psl.reset(ptr);
   }
   if (SUCCEEDED(hres)) {
      std::unique_ptr<IPersistFile, void (*)(IPersistFile*)> ppf{
        nullptr, [](IPersistFile* ppf) constexpr {
           ppf->Release();
        }
      };

      // Set the path to the shortcut target and add the description.
      psl->SetPath(origin.data());
      psl->SetDescription(description.data());

      // Query IShellLink for the IPersistFile interface, used for saving the
      // shortcut in persistent storage.
      {
         IPersistFile* ptr;
         hres = psl->QueryInterface(IID_IPersistFile, (LPVOID*)&ptr);
         ppf.reset(ptr);
      }

      if (SUCCEEDED(hres)) {
         // Save the link by calling IPersistFile::Save.
         hres = ppf->Save(utils::WidenString(link).data(), true);
      }
   }
   return hres;
}
}  // namespace win32