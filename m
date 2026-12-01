Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF82606A31A
	for <qemu-trivial@archiver.kernel.org>; Tue,  1 Dec 2026 20:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=U64qLIA0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:Date:Subject:To:in-reply-to:
	references; bh=nhKa1GEjDP0LccbRhnCJY6qg/KX6CFuLEIW46/Ipgzw=; b=U64qLIA0BSaJ7r
	1XTuOefpSBKevVl/NuyHV+Yh2BSdCxX/sitHtc/BKoDazyie3lrPosKNW3wlOpl8IzoMRfsjYiMa2
	LOEvObav9wNrgbTXDnr4PqxzdfO8pnFvVg+PRQz8+/CdqjSZbKSxN/uih0p6P38c9g1UjKpNBJX3d
	VBuHXb5TPtbDPzJT+3sq4SGLv6qtY42D2edNQqjz9AHsxUx3IAgboi8OZBwpwPHOv/vZeF4omOZwa
	0fsB3OgHPIByGKzzmJxOT33mmmtFrGobdK/gNJR0Tv96lVn7NWJ8eu5clBm34WcLNd5RnSpWvSh17
	aWXMZbsIGg5ZOMMGGcnQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xYU2h-0002zJ-BR; Tue, 01 Dec 2026 15:01:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@v22024089067283036.luckysrv.de>)
 id 1xYU2C-0002sv-Ao; Tue, 01 Dec 2026 15:01:04 -0500
Received: from v22024089067283036.luckysrv.de ([89.58.38.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@v22024089067283036.luckysrv.de>)
 id 1xYU2A-0000D6-D6; Tue, 01 Dec 2026 15:01:04 -0500
Received: by v22024089067283036.luckysrv.de (Postfix, from userid 1000)
 id 685F122A8921; Tue, 01 Dec 2026 20:49:09 +0100 (CET)
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org,
 Stefan Weil <sw@weilnetz.de>
Subject: [PATCH for 11.2] rcu: Fix compiler warning for Windows builds
Date: Tue,  1 Dec 2026 20:48:59 +0100
Message-ID: <20261201194859.607042-1-sw@weilnetz.de>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=89.58.38.52;
 envelope-from=stefan@v22024089067283036.luckysrv.de;
 helo=v22024089067283036.luckysrv.de
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Reply-to:  Stefan Weil <sw@weilnetz.de>
From:  Stefan Weil via <qemu-trivial@nongnu.org>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compiler warning:

    util/rcu.c:444:12: error:
      variable 'atfork_depth' set but not used [-Werror,-Wunused-but-set-global]

The variable is currently not used for Windows builds.

Signed-off-by: Stefan Weil <sw@weilnetz.de>
---
 util/rcu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/util/rcu.c b/util/rcu.c
index acac9446ea9..7979707bf85 100644
--- a/util/rcu.c
+++ b/util/rcu.c
@@ -441,16 +441,22 @@ static void rcu_init_complete(void)
     rcu_register_thread();
 }
 
+#ifdef CONFIG_POSIX
 static int atfork_depth = 1;
+#endif
 
 void rcu_enable_atfork(void)
 {
+#ifdef CONFIG_POSIX
     atfork_depth++;
+#endif
 }
 
 void rcu_disable_atfork(void)
 {
+#ifdef CONFIG_POSIX
     atfork_depth--;
+#endif
 }
 
 #ifdef CONFIG_POSIX
-- 
2.47.3


