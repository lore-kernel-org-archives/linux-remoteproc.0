Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710530;
	b=JQw4jkg1O/Ot2SpJdwpyk/EuaullQavpkfJ1P6zeBRf4iOslWQCrTo5j+zpVmujkjZCG
	 HXmcIo2hruSQ0/TL2n2oUYOYwc6Z/a+KXFofKa4TTxHoFJP0rgkGhdptM9vpNSCDwOB6w
	 FXFEQSKxLnqIWGRZ1qC/sx4nvrI8WVrsG0ZFFbmOAbqNUUh0WZjf2dujfxDNE+hk6KrVQ
	 84DiEhmR6FEUufOa8g0EA1pSMmq2xpLsWzWo+LkPyoTruYxnvcEEGgF2ckS9k++Z689k5
	 afyWnWocN5KA59eHOXeagQY6vYXtDP2YmUoXOllhmEBeC4mZuZJK5PhlFzPcmg3iUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710530;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=39gs1NEUNPANVRcw6hFks2rbN+ZThR3sKpp77LmxHdo=;
	b=KLMmXhz9Cv1ojAt93GdTdq42Nb20xl/cHEi3WHkkekqar1o7+G8s2fvqJ4K3jRhHmOY7
	 Tnad46w8vioqBtP2hk5kUah35RH/UBYiAnIg9b3OuZerD23FgeM3aVoPgTjVcsjfo9Ake
	 jrE630k2U8VWyeVl9kFdYWQpWzPNce86oW5I+ip0DgOz7TWRcgW41QgHvFBsgCAIbwIVM
	 i6dTQqabTtVbUY+PsKg/Nm6sPTeT1QIey0lCw7HV2C1Zf+fyWaf/t6P3TE7PAtxp7RQeO
	 +nrfmrNkRp3Q6u3Bk9pPAfys8PiDIkqEUkz7vV7/SqNint2XuMG+qAubODltUj/Ovzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E874606A31D
	for <linux-remoteproc@vger.kernel.org>; Tue,  8 Dec 2026 06:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E874606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-862990b7bbbso1387767a34.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 22:15:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710529; x=1797315329;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=39gs1NEUNPANVRcw6hFks2rbN+ZThR3sKpp77LmxHdo=;
        b=irEj/bvcXt6elLkPHSzymJ0d40jkCbg2tpw7E/LFx3N0x2D8WHJLUYrYCd7yMPKdzw
         wSxpTPE/l35kZkl9sIpZ4EwlQ1EWT6ItCx2K9xjgajfC1nX/0VzEAMcfkwySgNPmfNgl
         +Ny9tXEkDoiaKcQ2I5YcUELQZiIlfb6frbg9TJ5u1sgmbvfi4dvsP9XUNuX1nV0VlxFp
         5NBMG8sqKwL8tGbYtKgmBxqbJwxz3uu58aVWFGUqSWrjMrY3uy/cx20GD0yJ60GdkS9x
         OdwfLbLOQFEEeiSWjNdQJNsyd3KKprew2dkX/JqHBjAjFhuyRTfvXKAoVfIW0UxnKXfw
         Ud2w==
X-Gm-Message-State: APuU4Z+eCeIqTqYv1NDoVdAsT3MZePaBDlbRZHM1KNRVr9wzQyISFGgd
	8HnKK/uP/4YkcfUAbJVasOXDO29cwSKa1OTsPyMSnDk1bTVJh/WQhLWP
X-Gm-Gg: AZFdTZcG9GN6QMlbVfVVKDPal9rIvZhb1Biq38o3BfPe/qdVpp0anoXLF69QpQLECiE
	mWP4/L7OMPDQNBod379dH00CJG0fTtV/iskYFcfFlzRn7ndih1kSJeLl+/jusKppfoKBgAOT4R7
	G0a+mAZFHOCbUroZ90upzrwcps6LAWjTtkHw2hHMwdekia0hOV67goHZj724HNWQJQja4OfDENE
	xfLDW0oeTbzo4NYr4M3VJHaNx1zdGer1Z4kSwyfeyjS6tRFDQs0mnNnthMfQXzxIkbc35/Xp1de
	gNsJknbOGweWCvx5zwwyexx6Lg/74V0udU8xizYmgVBmY0kH7ighYQxCnvg/RA9wdVAgdjDdUsx
	a5t1a6zY5vcYXRpfxEIW5/0r1l0uVMIfTwP/LANZF+gA4Q3GpQDGSAwjwNFM016JoEeD6xLA1Xw
	O3Z5oIoNGQGbo1e+brkl4qf7amfQoF6EQoTv/jMzMyzdBna9A25fJ9nvxqNpjPvF4Z8aMdAJKb2
	vyVliqoAkXyO+JVBenZPvDz/I1RHBP7Akq8anfSCf+bhtf5sYDD2pBrgCpYcCcB9QLqDbgwaiia
	A5LiqteraTCeJ/Pk/mSyBgm0tg==
X-Received: by 2002:a05:6830:438b:b0:863:5d50:714a with SMTP id 46e09a7af769-863f89fb8d2mr12151871a34.13.1796710529124;
        Mon, 07 Dec 2026 22:15:29 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e67dbsm13037314a34.7.2026.12.07.22.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:15:28 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zijie Zhao <zijie4@illinois.edu>
Subject: Re: [PATCH] remoteproc: elf_loader: Bound the program header table
Date: Tue,  8 Dec 2026 00:15:27 -0600
Message-ID: <20261208061527.1263920-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111-c3-n021-v1-1-17c9151d0245@illinois.edu>
References: <20261111-c3-n021-v1-1-17c9151d0245@illinois.edu>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Bjorn, Mathieu,

Gentle ping on this patch. It still applies to rproc-next.

The recent fix 05966e0227b4 ("remoteproc: elf_loader: Fix overflow in
rproc_elf_load_segments()") checks each segment's data, but not the
program header table itself, so the e_phnum headers can still be read
past the end of the image.

Thanks,
Weidong
