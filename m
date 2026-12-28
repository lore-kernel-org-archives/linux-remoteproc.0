Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492685;
	b=XjN96Dmn/lBg5yCh5IDU5eB92PHmB0zfSv0eRUx7A9XqbNUvuuPI5ySVTX6Q70y+nZ4y
	 bI9h0v41LIbUqxNrVg64DTDRkj5KqYhhWexPcxU9lEAiAG77/N3NzC4WSy3Br2oWG9O6/
	 mWijSPmyMWtf0x6QzOVv46Jr04ATsLDGGRC8ZvnEgJ1K3D43o59Ob9qO2hq5GaIRC+zSX
	 yzOAOrm29QK1z72JtvfWEjCcurnhKv+wFbSbB1BJzms3REZNhRCTcjKNYE/YkVvIXNUjy
	 Lab4rt6TFP6ZfonaZNW06LJ/9GCudohqEoJef+Im9aQjpuMW7ZqAdjZEJWPSnCBRRFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
	b=pmOPI2Yu0KgA3NWVjywACP4XccI6HstqCjLqTUJ590K16MOjrArQUTfFRg+f/9dHEB5D
	 zptS1XfCj/X3jAzIWMUJ4ETZ5fU1dd++GvBr7RvDpyLv9bl80fCfkcguSPt7aSOrWCqOj
	 SQNfhFps8BZuK3jwlRKr+7Z6XtGREeIXIYZuZ+R/FYdZxrVu7LkMFYMz0iV2NzUhnDDgj
	 ZSEgA95qJAeuULGSDyJGgE9YG5IQcC7k1r5LvTnwlIQP3jmuvOjDCzT0y/92n0eRGgPYA
	 Lh/o2HqERIEe+ZVaVjM5IOP2KIO/7rUwFUvIKB3L8s61cScXpog4EYyoMJy9Zh78hGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWHE+4gA;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BBB606A687
	for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 21:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4BBB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWHE+4gA
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bdd39802fbso13472675e9.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 13:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492683; x=1799097483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=hWHE+4gAqfb43athrVRb/VKVKUrF/TEzBvO405fonau9dL2Mn2zEgeJulur8COE4/o
         u+66i2k78c3Qrhehs2aHZvWW7z+LBxft9F41WuHMHULHgaVFcsogvhxYrXK0ZQyxRyUr
         g65YKrVnAvq1Di55AdBc/rTUan7DV1wDCLd5bPaJ80JZM7foEJ/LFvVLRIcDrHqLb4QA
         O3qFuo4oZ8YSdyUBeXyNHo5Kzj9DVeETqJhTIAZafvmezBxrvjDEZQg8Egb5oU9wHPVB
         zUHLl74YRoARr+iWD28K4cCXRweD3DmAstoIb2ssW+B+tjrWIz3t1IA8H7tkqcoDoXM2
         bvgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492683; x=1799097483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=PYW3te4q4TgrzFyXSOjlA0YCcrnga0bJ6RT05AV5bU+Cxk0SgEudjQ+FASUMFa92iS
         2QpB+S9S9FUaxaz0HQLxsyG9X9zud+qEbpy6evjPcwLqJ2xZ1p0r0ColRwKRqMowgAsq
         g/Kp8zGO6AVoqznyskLl160NPprU7WeAn6Gf1G03vBIoHZ9K56ATYZLNt67GqIJ3x7EL
         5jIwfWcEsPcQZQOxyN9mYjTchN9lUDqeBkfp9evdyT7NZhgOhViVA7DscO5bcGZ5qRYC
         EFKKkusX0Ew7Zx65CH5cvziq2cFIk6B6TKwHJlydf/XtEpoCBbcy30saMH3EZd2/pVmQ
         8zyA==
X-Forwarded-Encrypted: i=1; AL+hErEraU1ig8zTHigfjO7igoBNOivecvVB33G+bc1EHN4BhDYLMMo30J8bx4qSEulGcrduSyVdtTLEw36B2X729Qr2@vger.kernel.org
X-Gm-Message-State: AB4q+uGyJrOvLqgkyLauskZkli+vHPczQ+up1NK5fGojgZPg9nk1SUJP
	XH+h8Xqy3l+lJq3S/NXeqDteyQdoz9Mun0PiIFodhdDaK1Z84Wh+Ytw5
X-Gm-Gg: AZFdTZd443bK2WAnItpjn57P/5ABfVi3xav70zaeO3kH0BvyOLUb/IgFWdnuHi83sTu
	XS6PdsH54fXh1NdQ/z6U28EuvU1ANStl3letlfNdVrKAkXIIghi8Vvn4E0t6vh2Fjv6hKHe5Pom
	LoUtvN7A5rRuS1hdOka4YaCQu/r55SGbI3aWeNfs7A8G0Bjf2wFom/vUQF/DBdqUBKPIhQa5qbs
	UeQm+uyqe8+rfTMoi8BsEeyjCOzC+Aa/BN6ahVtTC6FivUBOeIkVk8XHWlQUU4OEZ3STBFjDweG
	FN7XBLBiQXbR4pET4Uczpvyk8YNE0X9o8I5EhkHxxGWygX1dRgYc+0L0sUe8mAV6qWaSHAwYAmL
	D/CVhQLh8TXmfc9RIasQags2bEMC3OR0iexVKXJ49Md1GBZpnwoD4Iz+HgMYH1cOgHxGwOTRuCg
	cD/YBbXaILggImaGEmH6CMvxdbouTuApTXy+JVqqYjp4SKhtoUxxvW/w5VFz5PkMSThBAGPMFm/
	Z1+tkRD6KglKMEz8MmEN0Yt/BmiDehbphXT0VzEPPtqlLrySxowu9RnaykshfihfTYhFxKs+/jE
	Xq1PmzrDT0oIAfh6MNYlXfRrXr++s+qxPYUxcbHw9Y/97mXJixHwuk3f6kZnOcIR+z0loMP7CCL
	+8gBBLTaiKscZQ8fScWs7vPkKY3NsOfyFKQgNd0zM5YG3HDQj63NbNg==
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr310945735e9.32.1798492683080;
        Mon, 28 Dec 2026 13:18:03 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm394346515e9.4.2026.12.28.13.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:02 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: tien.nguyenminh@embeddedlinux.blog
Cc: wilken.gottwalt@posteo.net,
	andersson@kernel.org,
	baolin.wang@linux.alibaba.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	andre.przywara@arm.com,
	bage@debian.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] hwspinlock: sun6i: Get the clock and the reset without names
Date: Mon, 28 Dec 2026 23:17:59 +0200
Message-ID: <20261228211759.467573-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
References: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

this is needed and works on the Allwinner A733 too (Orange Pi 4 Pro). I had
made the same two-line change there, the patch id is identical to yours. The
node is in my local device tree, the A733 isn't described in mainline yet.

The driver probes and finds 32 locks. On each of them a lock taken through the
hwspinlock API reads back as taken and shows up in the status register, and one
taken directly in the register is refused by hwspin_trylock().

The API also takes a software lock, so for contention I used the lock register
directly: all eight cores (A55 and A76) added 1 to a shared counter 200000
times each. With the lock the total was exact, without it over 80% of the
updates were lost. I didn't test against the other processors on the chip.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
