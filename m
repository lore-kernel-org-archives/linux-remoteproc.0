Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908854;
	b=UYuM7PmyzA6Jsi2jWYQjrIclyN0mpV9/CG4BpyESSNlTzcLN/9eyZrUmktaMp+DSQf15
	 aNFJna0u/jJ6gizB9fcACScfwS9ZZZtAmof8TwqY1Xcnt3y6r6J5lxq6PKvYGVwcVo7K0
	 2LOIfkrMkj2fXKI2Cwdrgdj1O7O0EkKbFoI9j9ZoZE0Kuzs75hxHBAYjYZY7q4KMM++PN
	 GXRhF28xFZixFpXITJgk0FC5SOHl0oaTiCCZs/5gYufWtxL86LLzOPv5Ob2UiOAE6y+yA
	 7EukGUhN0YEdKH0/IKeTzJX9tfvSWhpXxUQ7VCRHjvFJW6enmlyv4EgNJCOfKT/a7rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
	b=X4801HhnblthD9WxpBH5di72j9ycyX2puMYk6Y9Bvr9ooLqLqkiBwxfU1L+40LQGUPBz
	 RflYggq34oy8QggsGTFRB9tuXMaL4uV+AJz837bB833zdSr7h2ilKNbHemMqXukZ8S/Rm
	 EuA8Abt9/FW4Pencf+OQHfKBmWJgIOAnmC0l2FvN3Y7lYO2xG2nxkSFJP32JHqM3rL9Gs
	 qZuSIyX98R1pbL3Z2X10fa0XOJ4lkIjcXNNCEGCwyOtOGtHw459LSVpbz6q9QlRnikccx
	 hFIndRWaOEmHnJP8pCdN2TGc8RMFS697NRaLJyQ3QmY8kqpqAuNm2fLrjPodv2m8y5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8684F606A325
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 13:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8684F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=KtBS2zOj
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4932b13c4ccso351773fac.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 05:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796908852; x=1797513652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=KtBS2zOjaIzFj0zIAy04TZZmZzu/3/R0bTgEqu8LydQwOkV/zHtNDYoE7pgmX5MvqB
         TqBb3t5eivqAfPrLEDKLYCxJcGhnpzxp7wIKu4zo1D1QUpJWzfNhfaTBbdSJi0f3U6Zn
         7PSZcWLKIVaEuGWJ1DRs4+oo+sTLNYUglZYH1pP/WECXkVJ3r0y+kjBruQHCbJihNszS
         GSLDBDhsqgCVS6Et3xY4NpHSn3mcSh5xVJawrslYUmaRhjvSbWwuI7t9unzSvwnE/b8k
         4VUfVQIA81QkafjOaHDM2A/DS8O6psUYoDoCU6C294vi8XH0YZyOQQWhHLeluOMEa3GX
         nUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908852; x=1797513652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=e/0cM7vMl+Hs/hU+5p2Wri9S5pz5r1BrHLgH9sYLIgvtBOz+2n4i+QFRQZEp323kkU
         JRNp9bz+E2yPN6SfYtyCvWf/jIPuBwIm438A99ODPXCkpysk42sCNQ9ZlnSbfzVq4Bfj
         nQXDrMrv2awZ+E48kRREQVyCY8s2vE/MaA3QqZy/I1JM9W3OHUZo5jH6iR/iWBqHG/PH
         Da7kCONeUgIwrmgwQGS8qO7wMD+0QySoJ+CXydE61UlCmHAkfagGz9QwpAkuu0oUXqkE
         C/0/0GiDjUhw3U74WGcjfG6+aJrbMLSx6mv3k6KfX7v8bkPEKTOSAKwdHDbgwm9ZaYa4
         1PkQ==
X-Forwarded-Encrypted: i=1; AL+hErHC62OYBYrEFhciBph/JJ9+mx5sML44U9Ri3rvoaPh3L7gEPLgXvQ2FxvR4XXm3UJIzDCFOjWDC+5UBb7A+6bIJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9cs0MRZAwiez8MBuwe/1cyotjUu/tCnUmPYcHv/nDyf4hOaXWk
	Cg7yfn24o+X4aQupnElio/u5aWNivtWUreWsleyAiq6bzBuOdIPt0knNep8aogkA9gk=
X-Gm-Gg: AZFdTZcDPtoRh4CP42uqPD6m6Mp65mBSqJGNUm7yRTbXvBKFa34vabtKoeTPgbi48j1
	3p/98BLnVFjN7ZXQX87/SkO9W8pjmfdPNXk7wFywxcgXl9Ns3aHJMIuT2HC6yu3QuI7RSagv97+
	QmZpMSG3vAGgKxLIoBm8auIe/D+Z+ys0sTieVNk4VnPfeoIY/zLGER9xBpu9DfrVYDXll3aQQSK
	y566UU4P9OUHL4q8dhukmlnzvlcEDcF1abWWdr4Sxq1ndBKgMkkpfXli/E84nDWvwz+3Jr4jiiD
	qiiQVYLgxHivcvJ1tRFk/hSJoKby0LL/snnmb1uedELKVbNUTA/onZ9lDpIP9dWYrs0WRyMNGvu
	wRykh73BCVvHnBG2YHMSI1BnKmrjn+dZdlpWEU8GmGp24USkBu+/i9gNfNwgfmlYVJP9iZJ5Mbu
	7z8s/JsCoVxMK7gwQVn8G2LezwcPkvwilyd4MfpoUg3a8PdtpH30+PELyCX2E1nHGbo3WxeaQVx
	IOmjhpseWqY+RU2uDj1A0jroHYi55Olpw7v6cxc4zeAsRAnhnYTg7TynZTJiWmqfpvQvdr0BTHd
	MpoHrnmNj9PqBY+qoom3qEEh20la72YE
X-Received: by 2002:a05:6808:50ac:b0:577:28d8:2882 with SMTP id 5614622812f47-57f93ebeb7amr4976363b6e.48.1796908852392;
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm4302799fac.9.2026.12.10.05.20.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Message-ID: <9025bd05-1f54-4f6d-a1a4-561c947e8201@riscstar.com>
Date: Thu, 10 Dec 2026 07:20:49 -0600
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init()
 for pre-allocated context
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Alex Elder <elder@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:24 PM, Mukesh Ojha wrote:
> Signed-off-by: Alex Elder<elder@riscstar.com>

https://lore.kernel.org/all/bbadc472-655f-442f-86fd-9d56ff84abfc@ieee.org/

I wrote the wrong thing here.  Please change this to:

Reviewed-by: Alex Elder <elder@riscstar.com>
