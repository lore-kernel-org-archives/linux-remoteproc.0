Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106957;
	b=ZAovJk+pWkVkoCAj8jkeBV0Y2ivV1oJTi2UW/7RtlzbHeMkDGRetyi1S9q/KnqMY/hCX
	 5K/0i5H74pSKq5LgMgereHeNrcd6t1bf6WxRH+WXiPxnfCKXjc8mB7bmO4Dcug12G3uc5
	 nHOwiXqxaTdm26cX33qwj7SJEKr7xDkkEjMNadbldMWB7HjLFyy7bX/xAU9pchKOuzvd2
	 ggue//8WtRuTVJPThlcMvWbx7xb7VWuyBmJeC5lMivvQp87RXwwcyyqzzK7fXsjYuyN+c
	 38kEbqAsrZdc6Wi8UNU+51sBI4VQltsOZUjizPbPj28mZT1Q0RyH/Dy4qrnmHgWBplQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106957;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C7Jgoi9wgKlubY5lrciuAgRjrHbEtrydN0zt+Em6OBQ=;
	b=m/vitTDoK9NcYNhlUxmYizm9gMuSFtLCqrWkSTqvO2rT30B2V+rizsEZ223QXiJjC2nP
	 8SSz9ZVaEAvC2cnDZFfEoSGEyNo+PSseDiNMeBerKUonyOZ/oL93zhhQh0Nx+n/2WU/0b
	 7MFj4gdZbi2Ac3xKuWkLhxiztasBBXlc17uvduT7/C88WSNLhhCqpnnpZaH4xcCEEwWeF
	 p/IYdhCOEP0ty3UV/m/PLEmPRgpswY414vq/v7kfTsvaickvhe83S3rCFUoLv8eL1RK0c
	 /9njuB6ISmliFvlEMyDqM/LHzHkA69j/InRrv5ta/Xa+0p6UsCDLTkYMO6VKxvmCGCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BykuayIP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAACE606A31A
	for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 10:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BykuayIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A8131F000D9;
	Thu, 24 Dec 2026 10:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106956;
	bh=C7Jgoi9wgKlubY5lrciuAgRjrHbEtrydN0zt+Em6OBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BykuayIPGoaOAtvrGXnlVGw92oC70Ou+hoOsK0IqB4ueqMfo3VuXnnVjtGQktVNSv
	 dFGsQr9EYG4OzIovGcy5ACDIxVtNZlnbdWbfMBLTjZTUwbwqtJf3iT46Z6j4iljiu0
	 6O0n8Y2iY3AF3E3CGzQxKVm5r/nmBu8I/hjR5w/BNbvtftUeQ1OvERjqnsjc9+rr8f
	 CiNvE6sU2YQ9LgB9xwvckmUu8zDCDNJ3sgffzhwQyBjTc4+fPloU3gwj+qhjUv3fYU
	 4/LA3quAi2mJORcEpbBViCuhbsqeqVyOMhwEM1DeCh9mgN94gIEyEZegaCB0iadYJ8
	 NgrlHeTycjYWg==
Message-ID: <sashiko-outbox-287175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] remoteproc: use sysfs_emit() in sysfs show functions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?0JbQsNC80LHQsNC60LjQtdCyINCg0LDQtNC40Lkg0KDQuNC60LDRgNC0?=
 =?utf-8?b?0LjQvdC+0LLQuNGH?= <r.zhambakiev@prosoftsystems.ru>
Cc: =?utf-8?b?bGludXgtcmVtb3RlcHJvY0B2Z2VyLmtlcm5lbC5vcmc=?= <linux-remoteproc@vger.kernel.org>
In-Reply-To: <20261224100204.67397-1-r.zhambakiev@prosoftsystems.ru>
References: <20261224100204.67397-1-r.zhambakiev@prosoftsystems.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 10:09:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] remoteproc: commit message understates firmware_show() OOB write
  size
- [Low] remoteproc: missing Fixes trailer for firmware_show() OOB write
  fix
--

commit df93dfd988e69738f46e4695e84833447ce1c18f
Author: Radiy Zhambakiev <r.zhambakiev@prosoftsystems.ru>

> remoteproc: use sysfs_emit() in sysfs show functions
>
> In firmware_show() firmware name of PAGE_SIZE bytes (4096) without
> a trailing newline could write 1 byte past the end of the sysfs buffer.

[Severity: Low]
Wouldn't a PAGE_SIZE-byte firmware name write 2 bytes past the end of the
PAGE_SIZE sysfs buffer rather than 1?  sprintf(buf, "%s\n", firmware)
writes both the newline and the terminating '\0', totaling PAGE_SIZE + 2
bytes.

> Replace sprintf() with sysfs_emit() in firmware_show(), do the same in
> state_show(), and name_show() for consistency as other functions already
> use it.
>
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
>
> Signed-off-by: Radiy Zhambakiev <r.zhambakiev@prosoftsystems.ru>

[Severity: Low]
This fixes a heap out-of-bounds write in firmware_show().  Should this
include:

  Fixes: 2aefbef04149 ("remoteproc: Add a sysfs interface for firmware and =
state")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224100204.6739=
7-1-r.zhambakiev@prosoftsystems.ru?part=3D1
