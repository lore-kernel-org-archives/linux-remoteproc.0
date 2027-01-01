Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830641;
	b=ZlGeK6MxMImIx5Jln89UtfaJHGejtsL1ZC69on0vDhPgqya9Bc+fm6Dv3RttMr8FLq7w
	 h16J7slh5i9njoB9hPnYAkXk7zavrj9ZKrLy4/S6Zzp8oZJsxK+Ym+l5NHrJ1Hb1N9vnc
	 047v//gps7tY8mYLbTsE24MuE8KMgAdoDbsYDbXXilmtypmfwoJKfopzVzUizoyAnEPgH
	 9vkr5I6r3g/WnI1asqST2LuKmrlMO6EdmYOHO6c6r4nLGOXnLqMiW7VkbdB1L7vidvBWQ
	 FqOfPuWOGHPjUjCSwPiiL0GzMJ7j4KIPcv/NyszzMB3uKGiJ+2M7rTpJxesEGUWb+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830641;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
	b=u2JGrK44PiTZMMCnKZTJvWRX/9U16Uq0yf8J/A/m3Y0YROS4XfAY14Mh06nSi00Cw/E/
	 UDBdfXGQkHUSzU7RT5H0XDkDhRpv1fF5l8l+xO90AzMZy7tm86tYAxS0t8yXnGQ65zrdY
	 9NtU+bd2rcL/zJlq2xEzaxwP1SVLq+vmXDyta5G4FbXIrMZzlJDOHsYqz1fGty21hXgF7
	 Z5NDY+W4t20RzExUt15eYMKe5RaN4e1q9LFucfR+K/ts6t0un15USLec5ghF4l+DyT0Ck
	 Ok8v2XDBBXXPH/xZ6iMpQOJQKfRsre7kISS00I+VH2Bd8zRhYKni9qahfuVNuaM7deA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=MPDlQqc6;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NtEjQ06h;
	arc=none smtp.remote-ip=23.251.234.59
Received: from e234-59.smtp-out.ap-northeast-1.amazonses.com (e234-59.smtp-out.ap-northeast-1.amazonses.com [23.251.234.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B15F606A31F;
	Fri,  1 Jan 2027 19:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B15F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=MPDlQqc6;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NtEjQ06h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798830639;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
	b=MPDlQqc6MD0dntF5lvFAd4hxzUNniyoIbgSCBZqxTZ2FTj51b3SAI0clxI0uo8nk
	1sv1uvGvmEjl/UR/0gNTOgpoa3YFvphm4TVbvhqi8omGjdu8zmwy3W8NYwt2QNo5IAl
	kpH/nkFI90y1zd0SfY6BlyxgfdWFqKFa2V05xW/k=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798830639;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
	b=NtEjQ06hxOffJYJ1Re+kNYDNyEqN1TnzgeivODmB9nflLy9LUiYI3Qz+tRMOLkl3
	e8S8Wh7ZbdzqBcEmsRW48lPBwqfjx8bovtNI5eTtEUMRga6uNqldOHZdxyDXT0VH6h+
	Rr8B60NEwh7bzvaP5ugp+f9A0ERFzV1Im3z+Y46o=
In-Reply-To: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Chia-I Wu <olvaffe@gmail.com>
Cc: sumit.garg@oss.qualcomm.com, andersson@kernel.org, 
	konradybcio@kernel.org, abelvesa@kernel.org, 
	robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, srini@kernel.org, ekansh.gupta@oss.qualcomm.com, 
	arnd@arndb.de, gregkh@linuxfoundation.org, 
	mathieu.poirier@linaro.org, linux-arm-msm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
Message-ID: <010601a2d2a94960-0b77614e-59c6-45ce-957e-40a804347e1b-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Fri, 1 Jan 2027 19:10:39 +0000
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2027.01.01-23.251.234.59

Hi Chia-I,

I ran into a related case on a Surface Laptop 7 (Snapdragon X Plus).
I boot at EL2 with slbounce, and my local 7.4-based kernel attaches
to the DSPs started by qebspil. As in the X1 WoA overlay after
8ba94ea5c001, the ADSP remoteproc node has no iommus property.

qcom_scm_assign_mem() returned -EINVAL and the ADSP FastRPC channel
kept reopening. I counted 7,308 failures in five seconds. Removing
just the memory-region reference from the ADSP FastRPC node stopped
the loop. Both FastRPC channels bound and the built-in speakers
worked, but this leaves the static Audio PD without a heap.

With qcom,vmids present and no iommus, fastrpc_init_reserved_mem()
still takes the SCM path and never reaches the identity-domain
check in 3/5. Do you know how Linux can tell whether the ADSP can
safely access this heap after the firmware handoff?

I can test on the Surface.

Best regards,
Jizhou Tong
