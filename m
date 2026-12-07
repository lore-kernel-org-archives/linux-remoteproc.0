Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662999;
	b=oFtWK0F2A3RrE5LK3x0mlUP9BVlCkngUyuMsyVYD8VV9NjJpQ9NfTiiRNLRb5JGITtA/
	 vehOc3fVxaPk5FtbUjUJkFK5Ozo9+TdnGGhqi5FTvB8Msg4JBnEHt0ZnBwpnz1o506mGC
	 vorr/PAWLFi+Uo8H9hjmeG//zSG9Wke/afa3jKj/GcH8ZJqHZP7zCtnplPcSmzz5EDjso
	 AxZqw17xj8GaXiD0NvCbLmCfQgbIH91sASHftaZrmXqyzF6kHCVwxBRlJkwBt6KBoJzda
	 B8CFjduU7+WzhzbSRKQ/hBdBGyERc1G+xP9yO9SvDzQi7TpTThRafVY3iV1JJ4ymKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662999;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qfgll5HNvxjmZCGwt/N1PDEO9E4r96pq5DlfSlDtnPw=;
	b=Bf4OA5S8MC3sfWI6tMJdLpcvVhrMUUYxkKcxIJJ6tj+jJ3/DLcmgNm0b3zxPECU75v38
	 UWrpRWkZYifKD/aCPKzag2DJwENnsrmH99qpVolJUvhdxW++dwfvS0ydyCT+dVbvrkTSl
	 Q8zAAVJeKv5Hwgxu5e1H/2bt8NQCA9iW+/yWgJOS0aSGjQ2ChJwM45lIrjdtvjfkxcQbN
	 d8sLTBwwZsuew6UnaAdAPa/AnAk2DqIP3pzfavojQl5UpAAG2qc1A75RM2GPp7ek30fKK
	 WlVE5zDsjH7Ld2GB4+UAgA0IAr64IdzOKIMIvOCL3Egoy0pgCLhpwDq9vn0P8zbB8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuZKbquS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09670606A31D;
	Mon,  7 Dec 2026 17:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuZKbquS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9BC1F00936;
	Mon,  7 Dec 2026 17:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662998;
	bh=Qfgll5HNvxjmZCGwt/N1PDEO9E4r96pq5DlfSlDtnPw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BuZKbquSEZ2WugaKgvBj4A/A3Uvjdsh6QqgBZjszG8XdmNY0A1VZVvNpQkv/I/QF1
	 uZ/E2L1JYeGFjVjD/EO9unSLEbvqnsHimF5d6ZDp7Who0CJ6HLxYd0rnktBjrTtNnb
	 pUwjXkfUD/0BNPnR0gz7lyPpKWVBZvnv7LSIYaPZdlcywgb1M+jFmbYKSb/jdnsOib
	 liTqgmp8fxp0XJNyc02qBp80RK60KNfop9+kBnztKKCg7ZcIIIZHz9YQBsR4tg2aAd
	 qZAiyPvrFCTR9W7j4Esp2mwc7FcDQ4JETAhhY3GmDHua56uzAwno+4sedFA/+h4Bbv
	 Ns/SPliU1nTJA==
Date: Mon, 7 Dec 2026 11:03:16 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Gerard Marull-Paretas <gerard@teslabs.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>
Subject: Re: [PATCH] dt-bindings: hwlock: st,stm32-hwspinlock: add mailbox
 cells and interrupt
Message-ID: <179666299634.1007109.8835763286712470402.robh@kernel.org>
References: <20261125135231.98914-1-gerard@teslabs.com>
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
In-Reply-To: <20261125135231.98914-1-gerard@teslabs.com>


On Wed, 25 Nov 2026 14:52:31 +0100, Gerard Marull-Paretas wrote:
> Besides locking, releasing a hardware semaphore raises the interrupt of
> each core that enabled it for that semaphore. On multi-core parts
> without an IPCC, such as the STM32H745/H747/H755/H757 (Cortex-M7 and
> Cortex-M4), this is how the cores signal each other, each semaphore
> serving as a doorbell.
> 
> Allow '#mbox-cells', its cell being the semaphore, and the interrupt of
> the semaphores. Each core has an interrupt of its own (HSEM1 for the
> Cortex-M7, HSEM2 for the Cortex-M4 on STM32H747), so a description
> gives the one of the CPU it is for.
> 
> PebbleOS, whose STM32H747 port uses the semaphores as doorbells between
> its two cores, describes and uses these.
> 
> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
> ---
>  .../bindings/hwlock/st,stm32-hwspinlock.yaml       | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

