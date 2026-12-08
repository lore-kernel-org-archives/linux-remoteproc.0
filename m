Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740286;
	b=zeIWc7pL30RuZXGRoar1WOdPyUfE8Z9Pz4ItZ4cTRHr6DX0KIlVFmrnzDpgvj2x4wbwj
	 xmV3KJ+XHu0CNzgyPkJ+sTGamQ8+PBrnnz89a8tetdpOhH4WgwpbyoAG25HShWCqq+f1T
	 wvjIZOP9Z4HVeif9QthvAo1fp2Z8qFqJ3kOfkSRnnFtkTbiw+aqoi9Bf9524ivU/Bpz6O
	 B+nL4gpmnsYVIhxcD6EviID69DB8203z//295vEI5uN01ZzQ4otQpWvnecSl+eCBtDwvc
	 kk2S8Vm+VKc9ML/tHSdUbMmUsIZ9Tab30CNADgAodOsb3LE5ET3U/rhWOcPTuthc8NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zTRTTYy/zjoQ33Xu4HAcMZRVY8q8ahd92JH9vUu1obk=;
	b=RvrZ5F63YzuYpanHVfzweSb9dOdgC5sx4aQV5M14W7i/WOTgJKU/n7ZXURPQeAcqJiDr
	 RvQnp3q4PkXo8ILOQA79OH8aZoBZcmbZO1IGL85WfsGpdNezSGCJ0FHmNsHOcRX3IUuag
	 Afc4gCysQOvEn08wlEfec4OaX609O+/J6cpOLF2ItLstKOYM171XbkW93cokPEG5YPM2q
	 zw+H7MUGS/Mq0cyK/3QGaMkTsAswckkR7skvBDyTXkVRK1ItAL+n2/ExRDkdnRTuPCGfb
	 5Hm3AkHze3AvKwn3P3YJzpJVIjJ3VoIe/e0xNzMK9h+n4DGTH02jJ6yzhUm97GduRHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yYnVgBP/";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC1F606A33B
	for <linux-remoteproc@vger.kernel.org>; Tue,  8 Dec 2026 14:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC1F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yYnVgBP/
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f041f88577so5078995ad.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 08 Dec 2026 06:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796740285; x=1797345085; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zTRTTYy/zjoQ33Xu4HAcMZRVY8q8ahd92JH9vUu1obk=;
        b=yYnVgBP/YVBZ+S+yDnk4qqQ9/Q2HPxug3SQq7Gv7vsPMMdxE+EF12Y+D2UzpXoQQoq
         /Fz9gQGNu8zhx6l2aMfNOdjGNcwijY6KN/mo+ASWU/1aywqeI8GEpnHHk8P8nXKeyWAT
         dvPTqRVWJeArSDTBv+Z2dhpZofjT1Ya16Gjum0ewyI9ED60QbyJS4vv8m8GBgYX2XEBQ
         txdSFtfKehfP2ng8oWRCjYX0FJtKlQHvHI15IjBx7iCSpIBPz1e7xVydPU7HnU96cqv6
         YmqQn9eAx2zDeu7dku8q09C/p7uJdAn1JUqq1asKk+Y1nUQNre4w54z0J+ChxaYZXEoq
         bV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740285; x=1797345085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zTRTTYy/zjoQ33Xu4HAcMZRVY8q8ahd92JH9vUu1obk=;
        b=VEeJ9bCZmAD3KNuNWkonuBMfHLmU7LEb8VhkgItmIxOAV/UzbvTeeV8PyEadgn23rE
         ELZmg+/gnbr1KClKgeYotK0UoXKE0ZEuGdxI8ryo7+HkPdN9WnKe2KWlX7xZXb0b5OYP
         GPyMI/KHZB32zS9rB0FBz1kxIpbeiQk32rGk2D4Af8Xw7LiiQ0gBj66nCgnwuM6P/zWs
         GfpmmOguJuNlsYVX2BLq66uuaUt9E24krVZsQOleaHa05S07wa7pmVcyXAZHZ9l1T3Iv
         8Em1fN1f37IO1+yDLR3oY+7AHk8DpaKi4sXnly2Zu+Y0QUBUmV7PbYWMr2GiuL4tMuiK
         rpvw==
X-Forwarded-Encrypted: i=1; AL+hErHLgnPgAfEjBHxu8JbIc0FgccecokjjFZrLumHgjXw6IhTCn/rZ37i7RMsyzV4Dqltd5GeDfoXF5ksIK/y0GGvv@vger.kernel.org
X-Gm-Message-State: AB4q+uG4VBT97IAkJ9X2CcksRBy02NnVkYreoC/co/GC2xO6t1eDlW2s
	0w2XLWSRhWlT1fViTjI0ODsoArzzxJ4tZlW6H6tV8wW//9rglqteIagNDc1adiZ30Io=
X-Gm-Gg: AZFdTZfITWJIGWlyIhFTzzoaO5g6hX94r/8J+SvNDl7gZ6Bfzxmx0zyuaqnYxe73IeV
	bMsixJbE2ctPz3/FrOVNx0ozj/YlNe0YBTnn+wwFSDwcwHnDltLBYH1UHZDKuV3QAn4pRyW0s4E
	RypoktS4xge1SUgiyMwDDmUgaJG4cDJKPyX6s0qK5yjh9CEl7HYxZJZ1OdpLUz2CvMi2JnetRWt
	KY4W0PGvM2ImGIXnu3RekWDbstJ1Yi8Can5AlZrLy42px0K4NFH9ZStOmKuQpzml3V2mZzLPHkg
	E8c8HHqOh2j01xMO6sISRIHZQZyr+mFmS5DqgZUzrlOTxCRbEJR/ekzBoiea78lTdM1wA1Weuuz
	BlEI6VCemrEB+OMDCZ+JIdh495FwZGwLZ24qIKbFu5boGmoKspZx6K+iID25VEszzdpExuBvYph
	Qg7vw07Acw5zq5ZRZcrqU7KiDy8vYRxdp4+qGnZ8ix7kIesJLD/et1aJ54C9xt/05aZMzV7QHJ0
	4RtNDYg9Opcps/DB3cEUSPbkSbXbvGwDGaYSncCmhzNktHKhCOoU5S24bWFvT8rXmJ5kPM5KFXf
	Gm9zppTu19v5Ksz3IK4bFpoK/2DHAQ==
X-Received: by 2002:a17:902:e887:b0:2f0:25ea:8fc6 with SMTP id d9443c01a7336-2f1ba15e0fcmr136072615ad.28.1796740284770;
        Tue, 08 Dec 2026 06:31:24 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:3cc0:305:3786:f7bb])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm69438285ad.46.2026.12.08.06.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:31:24 -0800 (PST)
Date: Tue, 8 Dec 2026 08:31:21 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Bjorn Andersson <andersson@kernel.org>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Zijie Zhao <zijie4@illinois.edu>
Subject: Re: [PATCH] remoteproc: elf_loader: Bound the program header table
Message-ID: <axgUudkKiLacrouI@p14s>
References: <20261111-c3-n021-v1-1-17c9151d0245@illinois.edu>
 <20261208061527.1263920-1-weidongw@illinois.edu>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208061527.1263920-1-weidongw@illinois.edu>

On Tue, Dec 08, 2026 at 12:15:27AM -0600, Weidong Wang wrote:
> Hi Bjorn, Mathieu,
> 
> Gentle ping on this patch. It still applies to rproc-next.
> 

Thanks for bringing this to my attention, it somehow fell off my radar.  I will
hopefully get to it by the end of the week.

> The recent fix 05966e0227b4 ("remoteproc: elf_loader: Fix overflow in
> rproc_elf_load_segments()") checks each segment's data, but not the
> program header table itself, so the e_phnum headers can still be read
> past the end of the image.
> 
> Thanks,
> Weidong
